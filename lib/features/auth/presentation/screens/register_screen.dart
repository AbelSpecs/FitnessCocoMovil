import 'package:pyrosfitmovil/core/extensions/l10n_extension.dart';
import 'package:pyrosfitmovil/core/services/coach_service.dart';
import 'package:flutter/material.dart';
import 'package:pyrosfitmovil/features/auth/presentation/widgets/registration_form_widget.dart';
import 'package:pyrosfitmovil/core/models/country_model.dart';
import 'package:pyrosfitmovil/core/models/phone_code_model.dart';
import 'package:pyrosfitmovil/core/services/general_service.dart';
import 'package:pyrosfitmovil/features/auth/data/services/auth_service.dart';
import 'package:pyrosfitmovil/theme/app_theme.dart';
import 'package:pyrosfitmovil/core/widgets/spinner.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  List<Country> countries = [];
  List<PhoneCode> phoneCodes = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final futures = await Future.wait([
      GeneralService.getCountries(),
      GeneralService.getPhoneCodes(),
    ]);

    setState(() {
      countries = futures[0] as List<Country>;
      phoneCodes = futures[1] as List<PhoneCode>;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (loading) {
      return Scaffold(
        backgroundColor: const Color(0xFF09090B),
        body: context.pyrosStyles.buildMeshBackground(
          child: Center(child: Spinner(size: 60, label: l10n.commonLoadingShort)),
        ),
      );
    }

    return RegistrationFormWidget(
      type: "coach",
      countries: countries,
      phoneCodes: phoneCodes,
      title: l10n.authRegisterCoachTitle,
      subtitle: "",
      successTitle: l10n.authRegisterSuccessTitle,
      successMessage: (form) => l10n.authRegisterCoachSuccessMessage(form.firstName),
      onSubmit: (form) async {
        final data = await AuthService.register(form);
        final rawId = data?['id'] ?? data?['userId'];
        final int? userId =
            rawId != null ? int.tryParse(rawId.toString()) : null;

        if (userId == null || userId == 0) {
          throw Exception(l10n.authRegisterUserIdError);
        }

        final coachCreated = await CoachService.createCoach({
          'userId': userId,
          'bio': '',
          'certifications': '',
        });

        if (coachCreated == null) {
          debugPrint("Aviso: CoachService.createCoach respondió vacío pero el usuario fue creado.");
        }
      },
    );
  }
}
