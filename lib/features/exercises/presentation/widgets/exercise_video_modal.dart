import 'package:pyrosfitmovil/core/widgets/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/models/exercise_model.dart';
import 'package:pyrosfitmovil/core/services/storage_service.dart';
import 'package:pyrosfitmovil/features/exercises/presentation/widgets/video_thumbnail_badge.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';

enum _VideoErrorType { noSource, youtubeLoadFailed, playbackFailed }

class ExerciseVideoModal extends StatefulWidget {
  final ExerciseModel exercise;

  const ExerciseVideoModal({super.key, required this.exercise});

  static void show(BuildContext context, ExerciseModel exercise) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF141416),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ExerciseVideoModal(exercise: exercise),
    );
  }

  @override
  State<ExerciseVideoModal> createState() => _ExerciseVideoModalState();
}

class _ExerciseVideoModalState extends State<ExerciseVideoModal> {
  String? _resolvedUrl;
  String? _youtubeId;
  bool _isLoading = true;
  _VideoErrorType? _errorType;
  String? _errorDetail;

  // VideoPlayer Controller (para videos de R2 / MP4)
  VideoPlayerController? _videoPlayerController;
  bool _isPlaying = false;
  bool _isMuted = false;

  // WebViewController (para YouTube)
  WebViewController? _webViewController;

  @override
  void initState() {
    super.initState();
    _initVideoSource();
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    super.dispose();
  }

  Future<void> _initVideoSource() async {
    final raw = widget.exercise.videoUrl?.trim() ?? widget.exercise.videoKey?.trim() ?? '';
    if (raw.isEmpty) {
      setState(() {
        _isLoading = false;
        _errorType = _VideoErrorType.noSource;
      });
      return;
    }

    final ytId = VideoThumbnailBadge.extractYoutubeId(raw);
    if (ytId != null) {
      _youtubeId = ytId;
      _initYouTubeWebView(ytId);
      return;
    }

    // Direct URL o Storage Key de Cloudflare R2
    String playableUrl = raw;
    if (!raw.startsWith('http://') && !raw.startsWith('https://')) {
      try {
        final downloadUrl = await StorageService.getServeDownloadUrl(raw);
        playableUrl = downloadUrl.isNotEmpty ? downloadUrl : StorageService.getServeUrl(raw);
      } catch (_) {
        playableUrl = StorageService.getServeUrl(raw);
      }
    }

    _resolvedUrl = playableUrl;
    await _initNativeVideoPlayer(playableUrl);
  }

  void _initYouTubeWebView(String ytId) {
    try {
      final controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.black)
        ..setNavigationDelegate(
          NavigationDelegate(
            onNavigationRequest: (request) => NavigationDecision.navigate,
            onWebResourceError: (error) {
              debugPrint('YouTube WebView Error: ${error.description}');
            },
          ),
        );

      if (controller.platform is AndroidWebViewController) {
        (controller.platform as AndroidWebViewController)
            .setMediaPlaybackRequiresUserGesture(false);
      }

      // Cargar el embed dentro de un HTML con baseUrl y Referrer-Policy explícitos
      // para cumplir con la política de origen/referer de YouTube (evita Error 153 / 152-4).
      final htmlContent = '''
        <!DOCTYPE html>
        <html>
          <head>
            <meta charset="utf-8" />
            <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
            <meta name="referrer" content="strict-origin-when-cross-origin" />
            <style>
              html, body {
                margin: 0;
                padding: 0;
                width: 100%;
                height: 100%;
                background-color: #000000;
                overflow: hidden;
              }
              iframe {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                border: 0;
              }
            </style>
          </head>
          <body>
            <iframe
              src="https://www.youtube-nocookie.com/embed/$ytId?enablejsapi=1&autoplay=1&playsinline=1&rel=0&modestbranding=1&fs=1&origin=https://pyrosfit.com"
              title="YouTube video player"
              referrerpolicy="strict-origin-when-cross-origin"
              allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
              allowfullscreen>
            </iframe>
          </body>
        </html>
      ''';

      controller.loadHtmlString(
        htmlContent,
        baseUrl: 'https://pyrosfit.com',
      );

      if (mounted) {
        setState(() {
          _webViewController = controller;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorType = _VideoErrorType.youtubeLoadFailed;
          _errorDetail = e.toString();
        });
      }
    }
  }

  Future<void> _initNativeVideoPlayer(String url) async {
    try {
      final controller = VideoPlayerController.networkUrl(Uri.parse(url));
      await controller.initialize();
      controller.setLooping(true);
      controller.play();

      controller.addListener(() {
        if (mounted) {
          setState(() {
            _isPlaying = controller.value.isPlaying;
          });
        }
      });

      if (mounted) {
        setState(() {
          _videoPlayerController = controller;
          _isPlaying = true;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorType = _VideoErrorType.playbackFailed;
        });
      }
    }
  }

  void _togglePlayPause() {
    if (_videoPlayerController == null) return;
    if (_videoPlayerController!.value.isPlaying) {
      _videoPlayerController!.pause();
    } else {
      _videoPlayerController!.play();
    }
  }

  void _toggleMute() {
    if (_videoPlayerController == null) return;
    final newVolume = _isMuted ? 1.0 : 0.0;
    _videoPlayerController!.setVolume(newVolume);
    setState(() => _isMuted = !_isMuted);
  }

  Future<void> _openExternalYouTube() async {
    if (_youtubeId == null) return;
    final uri = Uri.parse('https://www.youtube.com/watch?v=$_youtubeId');
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          left: 16,
          right: 16,
          top: 12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Handle Bar
            Center(
              child: Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Header con Nombre del Ejercicio y Botón de Cerrar
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.exercise.name,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppTheme.primary.withValues(alpha: 0.3)),
                            ),
                            child: Text(
                              widget.exercise.muscleGroup.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                color: AppTheme.primaryGlow,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            _youtubeId != null ? Icons.smart_display_rounded : Icons.cloud_done_rounded,
                            size: 14,
                            color: _youtubeId != null ? Colors.redAccent : AppTheme.primaryGlow,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _youtubeId != null ? 'YouTube' : 'Cloudflare R2 HD',
                            style: const TextStyle(fontSize: 11, color: Colors.white60),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close_rounded, color: Colors.white70),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Contenedor del Reproductor de Video (Aspect Ratio 16:9)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                color: Colors.black,
                height: 220,
                width: double.infinity,
                child: _buildPlayerContent(context),
              ),
            ),
            const SizedBox(height: 12),

            // Controles de Reproducción para videos nativos (R2 / MP4)
            if (_videoPlayerController != null && _videoPlayerController!.value.isInitialized) ...[
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      _isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_fill_rounded,
                      color: AppTheme.primaryGlow,
                      size: 32,
                    ),
                    onPressed: _togglePlayPause,
                  ),
                  Expanded(
                    child: VideoProgressIndicator(
                      _videoPlayerController!,
                      allowScrubbing: true,
                      colors: const VideoProgressColors(
                        playedColor: AppTheme.primary,
                        bufferedColor: Colors.white24,
                        backgroundColor: Colors.white10,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      _isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                      color: Colors.white70,
                      size: 20,
                    ),
                    onPressed: _toggleMute,
                  ),
                ],
              ),
            ],

            // Botón directo para YouTube
            if (_youtubeId != null) ...[
              ElevatedButton.icon(
                onPressed: _openExternalYouTube,
                icon: const Icon(Icons.smart_display_rounded, color: Colors.white, size: 18),
                label: Text(l10n.exerciseVideoWatchOnYoutube, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFCC0000),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
              const SizedBox(height: 10),
            ],

            // Descripción técnica / Consejos del ejercicio
            if (widget.exercise.description?.trim().isNotEmpty == true) ...[
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF18181B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border.withValues(alpha: 0.6)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.info_outline_rounded, size: 14, color: AppTheme.primaryGlow),
                        const SizedBox(width: 6),
                        Text(
                          l10n.exerciseVideoTechniqueTitle,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ExpandableText(
                      text: widget.exercise.description!,
                      maxLines: 3,
                      style: const TextStyle(fontSize: 12, color: Colors.white70, height: 1.35),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),

            // Botón Copiar Enlace
            if (_resolvedUrl != null || _youtubeId != null)
              OutlinedButton.icon(
                icon: const Icon(Icons.copy_rounded, size: 15, color: Colors.white70),
                label: Text(l10n.exerciseVideoCopyLink, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                onPressed: () async {
                  final link = _resolvedUrl ?? 'https://www.youtube.com/watch?v=$_youtubeId';
                  await Clipboard.setData(ClipboardData(text: link));
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(context.l10n.exerciseVideoLinkCopied),
                        backgroundColor: const Color(0xFF10B981),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String? _resolveErrorMessage(BuildContext context) {
    final l10n = context.l10n;
    switch (_errorType) {
      case _VideoErrorType.noSource:
        return l10n.exerciseVideoNoSource;
      case _VideoErrorType.youtubeLoadFailed:
        return l10n.exerciseVideoYoutubeError(_errorDetail ?? '');
      case _VideoErrorType.playbackFailed:
        return l10n.exerciseVideoPlaybackError;
      case null:
        return null;
    }
  }

  Widget _buildPlayerContent(BuildContext context) {
    final l10n = context.l10n;
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: AppTheme.primary),
            const SizedBox(height: 12),
            Text(
              l10n.exerciseVideoLoadingPlayer,
              style: const TextStyle(color: Colors.white60, fontSize: 12),
            ),
          ],
        ),
      );
    }

    final errorMessage = _resolveErrorMessage(context);
    if (errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, size: 36, color: Colors.redAccent),
              const SizedBox(height: 8),
              Text(
                errorMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              if (_youtubeId != null) ...[
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _openExternalYouTube,
                  icon: const Icon(Icons.open_in_new_rounded, size: 16),
                  label: Text(l10n.exerciseVideoOpenYoutube),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                ),
              ],
            ],
          ),
        ),
      );
    }

    // Reproductor YouTube (WebView embebido con baseUrl)
    if (_webViewController != null) {
      return WebViewWidget(controller: _webViewController!);
    }

    // Reproductor Nativo de Video (Cloudflare R2 / MP4)
    if (_videoPlayerController != null && _videoPlayerController!.value.isInitialized) {
      return GestureDetector(
        onTap: _togglePlayPause,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: AspectRatio(
                aspectRatio: _videoPlayerController!.value.aspectRatio,
                child: VideoPlayer(_videoPlayerController!),
              ),
            ),
            if (!_isPlaying)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white30),
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  size: 36,
                  color: Colors.white,
                ),
              ),
          ],
        ),
      );
    }

    return Center(
      child: Text(
        l10n.exerciseVideoUnavailable,
        style: const TextStyle(color: Colors.white54, fontSize: 13),
      ),
    );
  }
}
