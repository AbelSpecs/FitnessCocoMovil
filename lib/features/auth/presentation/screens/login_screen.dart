import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/widgets/legal/terms_dialog.dart';
import 'package:pyrosfitmovil/core/widgets/pyros_flame_logo.dart';
import 'package:pyrosfitmovil/core/services/storage_service.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';
import 'package:pyrosfitmovil/core/widgets/spinner.dart';

import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:pyrosfitmovil/features/auth/data/services/auth_service.dart';
import 'package:pyrosfitmovil/core/services/user_service.dart';
import 'package:pyrosfitmovil/core/services/student_service.dart';
import 'package:pyrosfitmovil/core/services/coach_service.dart';
import 'package:pyrosfitmovil/features/auth/presentation/controllers/auth_provider.dart';
import 'package:pyrosfitmovil/features/auth/data/models/user_auth_model.dart';
import 'package:logger/logger.dart';

final logger = Logger();

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _userNameController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _acceptedTerms = false;
  String _error = "";

  @override
  void dispose() {
    _userNameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes aceptar los Términos y Condiciones y la Política de Privacidad.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _error = "";
      _isLoading = true;
    });

    try {
      final userName = _userNameController.text.trim();
      final password = _passwordController.text;

      // 1. Llamada al servicio auth.service
      final data = await AuthService.login(LoginCredentials(
        userName: userName,
        password: password,
      ));
      logger.i(data);

      final String id = data['id'].toString();
      final String token = data['token'] as String;
      // @abel seguir revisando ma;ana
      // 2. Llamadas concurrentes a servicios de usuario
      final userData = await UserService.getUser(id);
      final studentData = await StudentService.getStudentByUserId(id);
      final coachData = await CoachService.getCoachByUserId(id);

      // Helper para extraer datos de forma segura
      Map<String, dynamic>? extractData(Map<String, dynamic>? rawData) {
        if (rawData == null) return null;
        if (rawData.containsKey('data')) {
          if (rawData['data'] == null) return null;
          return rawData['data'] as Map<String, dynamic>;
        }
        return rawData;
      }

      final studentMap = extractData(studentData);
      final coachMap = extractData(coachData);
      final userMap = extractData(userData);

      // 3. Determinar rol de manera robusta (idéntico a la web en fix/beta-bugs)
      final bool isRealCoach = coachMap != null && (coachMap['id'] as int? ?? 0) > 0;
      final Role role = isRealCoach ? Role.coach : Role.student;

      int studentId = studentMap?['id'] as int? ?? 0;
      int coachId = coachMap?['id'] as int? ?? 0;

      int myCoachId = 0;
      if (!isRealCoach && studentMap != null) {
        final details = await UserService.getUserDetails(id);
        final detailsMap = extractData(details);

        if (detailsMap != null && detailsMap['coach'] != null) {
          myCoachId = detailsMap['coach']['id'] as int? ?? 0;
        }
      } else if (isRealCoach) {
        myCoachId = 0;
      }

      final profilePicKey = (userMap?['profilePictureKey'] ??
              userMap?['profilePicture'] ??
              coachMap?['profilePictureKey'] ??
              studentMap?['profilePictureKey']) as String?;
      final profilePicUrl = profilePicKey != null
          ? StorageService.getServeUrl(profilePicKey)
          : null;

      final bannerPicKey = (coachMap?['bannerPictureKey'] ??
              coachMap?['bannerPicture'] ??
              coachMap?['bannerUrl'] ??
              userMap?['bannerPictureKey']) as String?;
      final bannerPicUrl = bannerPicKey != null
          ? StorageService.getServeUrl(bannerPicKey)
          : null;

      UserAuth userAuth = UserAuth(
        id: userMap?['id'] as int? ?? int.parse(id),
        studentId: studentId != 0 ? studentId : null,
        coachId: coachId != 0 ? coachId : null,
        myCoachId: myCoachId != 0 ? myCoachId : null,
        isAdmin: data['isAdmin'] == true || userMap?['isAdmin'] == true,
        isSupervisor: data['isSupervisor'] == true || userMap?['isSupervisor'] == true,
        email: userMap?['email'] as String?,
        firstName: userMap?['firstName'] as String?,
        role: role,
        profilePictureKey: profilePicKey,
        profilePictureUrl: profilePicUrl,
        bannerPictureKey: bannerPicKey,
        bannerPictureUrl: bannerPicUrl,
      );

      // 4. Guardar en tu manejador de estado (Provider)
      if (token.isNotEmpty && mounted) {
        await Provider.of<AuthProvider>(context, listen: false)
            .setAuth(userAuth, token);
      }

      // 5. Notificación de éxito
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.authLoginSuccess),
            backgroundColor: const Color.fromRGBO(253, 91, 11, 1),
          ),
        );

        // 6. Navegación al Dashboard (GoRouter)
        context.go('/');
      }
    } catch (err) {
      final errorMessage = err.toString().replaceAll("Exception: ", "");
      setState(() {
        // Adaptación del mapeo de errores de Axios/Fetch
        _error = errorMessage;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
          ),
        );
      }
      logger.e('Error en login: $_error');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Definición de la paleta de colores oscura/moderna de PyrosFit (Estilo Tailwind/Shadcn)
    const backgroundColor =
        Color(0xFF09090B); // Negro zinc-950 puro (bg-background)
    const borderColor = Color(0xFF27272A); // Gris zinc-800 (border-border)
    const textMuted =
        Color(0xFFA1A1AA); // Gris zinc-400 (text-muted-foreground)

    // Naranja Pyros oficial (bg-gradient-primary)
    const primaryGradient = [
      Color.fromRGBO(253, 91, 11, 1),
      Color.fromRGBO(255, 170, 48, 1)
    ];

    // Ajuste de Transparencia Real: bg-card/80 -> Color Zinc-900 con 80% de opacidad (0xCC en Hexadecimal)
    const cardColorTransparent = Color(0xCC18181B); // text-muted-foreground

    return Scaffold(
        backgroundColor: backgroundColor,
        body: context.pyrosStyles.buildMeshBackground(
          child: Stack(
            children: [
              // 1. Fondo con Gradiente Mesh Fijo
              Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(-0.8, -0.6),
                    radius: 1.2,
                    colors: [
                      Color.fromARGB(255, 86, 50,
                          32), // Brillo sutil grisáceo en la esquina
                      backgroundColor,
                    ],
                  ),
                ),
              ),

              Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(1, 1.2),
                    radius: 1.2,
                    colors: [
                      Color.fromARGB(255, 86, 50,
                          32), // Brillo sutil grisáceo en la esquina
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              // 2. Contenido Centrado Scrolleable (Evita errores de overflow con el teclado)
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing:
                          32.0, // Layout espaciado uniforme (Equivalente a space-y-8)
                      children: [
                        // --- SECCIÓN LOGO ---
                        Column(
                          spacing: 12.0, // gap-3
                          children: [
                            // Isotipo Oficial de Llama PyrosFit
                            const PyrosFlameLogo(
                              size: 72,
                              showGlow: true,
                              borderRadius: 18,
                            ),
                            Text('PyrosFit',
                                style:
                                    Theme.of(context).textTheme.displayLarge),
                            const SizedBox(height: 2),
                            const Text(
                              'BY GEEKSOLUTIONS',
                              style: TextStyle(
                                color: Color(0xFFA1A1AA),
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2.2,
                              ),
                            ),
                          ],
                        ),

                        // --- TARJETA DE LOGIN (CARD) ---
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(
                                sigmaX: 12.0, sigmaY: 12.0), // backdrop-blur-md
                            child: Container(
                              padding: const EdgeInsets.all(32.0), // p-8
                              decoration: BoxDecoration(
                                color: cardColorTransparent, // bg-card/80
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: borderColor),
                              ),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  spacing:
                                      24.0, // space-y-6 del contenedor del card
                                  children: [
                                    // Cabecera del Card
                                    Column(
                                      spacing: 4.0,
                                      children: [
                                        Text(
                                          l10n.authLoginTitle,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Text(
                                          l10n.authLoginSubtitle,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: textMuted,
                                          ),
                                        ),
                                      ],
                                    ),

                                    // Alerta de Error (Si existe)
                                    if (_error.isNotEmpty)
                                      Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: Colors.red.withValues(
                                              alpha: 0.1), // bg-destructive/10
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              color:
                                                  Colors.red.withValues(alpha: 0.2)),
                                        ),
                                        child: Text(
                                          _error,
                                          style: const TextStyle(
                                              color: Colors.redAccent,
                                              fontSize: 14),
                                        ),
                                      ),

                                    // Bloque de Inputs
                                    Column(
                                      spacing: 16.0, // space-y-4 del Formulario
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Campo: Usuario
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: 8.0,
                                          children: [
                                            Text(l10n.authUsernameLabel,
                                                style: const TextStyle(
                                                    color: Colors.white,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                            TextFormField(
                                              controller: _userNameController,
                                              style: const TextStyle(
                                                  color: Colors.white),
                                              decoration: _buildInputDecoration(
                                                  l10n.authUsernameHint, borderColor),
                                              validator: (value) =>
                                                  value == null || value.isEmpty
                                                      ? l10n.commonRequiredField
                                                      : null,
                                            ),
                                          ],
                                        ),

                                        // Campo: Contraseña
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          spacing: 8.0,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(l10n.authPasswordLabel,
                                                    style: const TextStyle(
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.w500)),
                                                GestureDetector(
                                                  onTap: () {
                                                    context.push('/forgot-password');
                                                  },
                                                  child: Text(
                                                    l10n.authForgotPasswordLink,
                                                    style: const TextStyle(
                                                      color: Color(0xFFF97316),
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            TextFormField(
                                              controller: _passwordController,
                                              obscureText: true,
                                              style: const TextStyle(
                                                  color: Colors.white),
                                              decoration: _buildInputDecoration(
                                                  '••••••••', borderColor),
                                              validator: (value) =>
                                                  value == null || value.isEmpty
                                                      ? l10n.commonRequiredField
                                                      : null,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),

                                    // Checkbox Términos y Condiciones (Actividad T-23)
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: Checkbox(
                                            value: _acceptedTerms,
                                            activeColor: AppTheme.primary,
                                            checkColor: Colors.black,
                                            side: const BorderSide(color: borderColor),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                            onChanged: (val) => setState(() => _acceptedTerms = val ?? false),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () => setState(() => _acceptedTerms = !_acceptedTerms),
                                            child: RichText(
                                              text: TextSpan(
                                                style: const TextStyle(color: textMuted, fontSize: 11, height: 1.35),
                                                children: [
                                                  TextSpan(text: l10n.authAcceptTermsPrefix),
                                                  WidgetSpan(
                                                    alignment: PlaceholderAlignment.baseline,
                                                    baseline: TextBaseline.alphabetic,
                                                    child: GestureDetector(
                                                      onTap: () => TermsDialog.show(
                                                        context,
                                                        initialTab: 0,
                                                        onAccept: () => setState(() => _acceptedTerms = true),
                                                      ),
                                                      child: Text(
                                                        l10n.authTermsAndConditions,
                                                        style: const TextStyle(
                                                          color: AppTheme.primaryGlow,
                                                          fontSize: 11,
                                                          fontWeight: FontWeight.bold,
                                                          decoration: TextDecoration.underline,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  TextSpan(text: l10n.authAcceptTermsAnd),
                                                  WidgetSpan(
                                                    alignment: PlaceholderAlignment.baseline,
                                                    baseline: TextBaseline.alphabetic,
                                                    child: GestureDetector(
                                                      onTap: () => TermsDialog.show(
                                                        context,
                                                        initialTab: 1,
                                                        onAccept: () => setState(() => _acceptedTerms = true),
                                                      ),
                                                      child: Text(
                                                        l10n.authPrivacyPolicy,
                                                        style: const TextStyle(
                                                          color: AppTheme.primaryGlow,
                                                          fontSize: 11,
                                                          fontWeight: FontWeight.bold,
                                                          decoration: TextDecoration.underline,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  const TextSpan(text: '.'),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    // Botón Submit (Hero Variant / Gran gradiente)
                                    Container(
                                      height: 48,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        gradient: (_isLoading || !_acceptedTerms)
                                            ? null
                                            : const LinearGradient(
                                                colors: primaryGradient),
                                        color: (_isLoading || !_acceptedTerms)
                                            ? Colors.grey[850]
                                            : null,
                                      ),
                                      child: ElevatedButton(
                                        onPressed:
                                            (_isLoading || !_acceptedTerms) ? null : _handleLogin,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.transparent,
                                          shadowColor: Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                        ),
                                        child: _isLoading
                                            ? const SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: Spinner(size: 20),
                                              )
                                            : Text(
                                                l10n.authSignInButton,
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                      ),
                                    ),

                                    // Link de Registro
                                    Column(
                                      children: [
                                        Wrap(
                                          alignment: WrapAlignment.center,
                                          crossAxisAlignment: WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                                l10n.authAreYouCoach,
                                                style: const TextStyle(
                                                    color: textMuted,
                                                    fontSize: 14)),
                                            GestureDetector(
                                              onTap: () {
                                                context.go('/register');
                                              },
                                              child: Text(
                                                l10n.authRegisterHere,
                                                style: const TextStyle(
                                                  color: Color(
                                                      0xFFF97316), // text-primary
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Wrap(
                                          alignment: WrapAlignment.center,
                                          crossAxisAlignment: WrapCrossAlignment.center,
                                          children: [
                                            Text(
                                                l10n.authWantToTrain,
                                                style: const TextStyle(
                                                    color: textMuted,
                                                    fontSize: 14)),
                                            GestureDetector(
                                              onTap: () {
                                                context.go(
                                                    '/register-info?coachId=9');
                                              },
                                              child: Text(
                                                l10n.authCreateAccountHere,
                                                style: const TextStyle(
                                                  color: Color(
                                                      0xFFF97316), // text-primary
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                          child: Text(
                                            l10n.authClientInviteNote,
                                            style: const TextStyle(
                                              color: textMuted,
                                              fontSize: 11.5,
                                              height: 1.3,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  // Estilo personalizado para los inputs idénticos a Shadcn/ui (Input bg-input/60)
  InputDecoration _buildInputDecoration(String hint, Color borderCol) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF52525B), fontSize: 14),
      filled: true,
      fillColor: const Color(0xFF27272A).withValues(alpha: 0.6), // bg-input/60
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: borderCol),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
            color: Color(0xFFF97316), width: 1.5), // Foco naranja
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }
}
