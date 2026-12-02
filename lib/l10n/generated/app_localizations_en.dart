// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonSave => 'Save';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonClose => 'Close';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonLoadingShort => 'Loading';

  @override
  String get commonError => 'Error';

  @override
  String get commonUnderstood => 'Got it';

  @override
  String get commonComingSoon => 'Coming soon';

  @override
  String get commonSend => 'Send';

  @override
  String get commonSending => 'Sending...';

  @override
  String get commonNext => 'Next';

  @override
  String get commonPrevious => 'Previous';

  @override
  String get commonRequiredField => 'Required field';

  @override
  String commonCopyright(int year) {
    return '© $year PyrosFit. All rights reserved.';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navClients => 'Clients';

  @override
  String get navRoutine => 'Routine';

  @override
  String get navRanking => 'Ranking';

  @override
  String get navProfile => 'Profile';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageDialogTitle => 'Select language';

  @override
  String get languageAuto => 'Automatic (by region)';

  @override
  String get languageAutoSubtitle => 'Uses your device\'s system language';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get profileAccountSecurity => 'Account & Security';

  @override
  String get profileUserRole => 'User role';

  @override
  String get profileRoleCoach => 'Coach';

  @override
  String get profileRoleStudent => 'Student';

  @override
  String get profileMember => 'Membership';

  @override
  String get profileMemberSubtitle => 'Manage your membership';

  @override
  String get profileSupport => 'Support & Report a Bug';

  @override
  String get profileSupportSubtitle => 'Submit a bug report or suggestion';

  @override
  String get profileTerms => 'Terms & Privacy';

  @override
  String get profileTermsSubtitle => 'Terms of service and data policy';

  @override
  String get profileDeleteAccount => 'Delete my account';

  @override
  String get profileDeleteAccountSubtitle =>
      'Permanently delete your account and data';

  @override
  String get profileLogout => 'Sign out';

  @override
  String get supportTitleTicket => 'Support & Bug Report';

  @override
  String get supportTitleDelete => 'Delete my account';

  @override
  String get supportTitlePayments => 'Payments';

  @override
  String get supportReload => 'Reload';

  @override
  String get supportLoadErrorTitle => 'Could not load the support portal';

  @override
  String get supportLoadErrorSubtitle =>
      'Check your internet connection and try again.';

  @override
  String get supportLoadingPortal => 'Opening portal...';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorSubtitle => 'An unexpected error occurred. Please try again.';

  @override
  String get errorTryAgain => 'Try Again';

  @override
  String get errorGoHome => 'Go Home';

  @override
  String get authLoginSuccess => 'Signed in successfully!';

  @override
  String get authLoginTitle => 'Sign In';

  @override
  String get authLoginSubtitle => 'Enter your credentials to continue';

  @override
  String get authUsernameLabel => 'Username';

  @override
  String get authUsernameHint => 'username';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String get authForgotPasswordLink => 'Forgot your password?';

  @override
  String get authAcceptTermsPrefix => 'I have read and accept the ';

  @override
  String get authTermsAndConditions => 'Terms & Conditions';

  @override
  String get authAcceptTermsAnd => ' and the ';

  @override
  String get authPrivacyPolicy => 'Privacy Policy';

  @override
  String get authSignInButton => 'Sign In';

  @override
  String get authAreYouCoach => 'Are you a coach? ';

  @override
  String get authRegisterHere => 'Register Here';

  @override
  String get authWantToTrain => 'Want to train? ';

  @override
  String get authCreateAccountHere => 'Create your account here';

  @override
  String get authClientInviteNote =>
      '* If you are a client, ask your coach to share your registration link.';

  @override
  String get authRegisterCoachTitle => 'Create Account';

  @override
  String get authRegisterStudentTitle => 'Personal Information';

  @override
  String get authRegisterStudentSubtitle =>
      'Tell us about yourself to personalize your training';

  @override
  String get authRegisterSuccessTitle => 'Registration successful!';

  @override
  String authRegisterCoachSuccessMessage(String firstName) {
    return 'Thank you $firstName, your coach account has been created successfully. You can now sign in.';
  }

  @override
  String authRegisterStudentSuccessMessage(String firstName) {
    return 'Thank you $firstName, your information has been registered successfully. You can now sign in.';
  }

  @override
  String get authRegisterUserIdError =>
      'Could not retrieve the registered user identifier.';

  @override
  String get authRegisterButton => 'Sign Up';

  @override
  String get authAlreadyHaveAccount => 'Already have an account? ';

  @override
  String get authSignInLink => 'Sign in';

  @override
  String authStep1Title(int total) {
    return 'Step 1 of $total: Basic information';
  }

  @override
  String authStep2Title(int total) {
    return 'Step 2 of $total: Additional information';
  }

  @override
  String get authStep3Title => 'Step 3 of 3: Training';

  @override
  String get authFirstNameLabel => 'First Name';

  @override
  String get authLastNameLabel => 'Last Name';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authEmailHint => 'you@email.com';

  @override
  String get authUsernameInputHint => 'Username';

  @override
  String get authConfirmPasswordLabel => 'Confirm Password';

  @override
  String get authBirthdateLabel => 'Date of Birth';

  @override
  String get authBirthdateHint => 'Select your date';

  @override
  String get authCountryLabel => 'Country';

  @override
  String get authCountryHint => 'Select your country';

  @override
  String get authCityLabel => 'City';

  @override
  String get authCityHint => 'Select city';

  @override
  String get authPhoneLabel => 'Phone';

  @override
  String get authAddressLabel => 'Address';

  @override
  String get authWeightKgLabel => 'Weight (kg)';

  @override
  String get authGoalsLabel => 'Goals';

  @override
  String get goalMuscle => 'Muscle gain';

  @override
  String get goalFatLoss => 'Fat loss';

  @override
  String get goalStrength => 'Build strength';

  @override
  String get goalEndurance => 'Build endurance';

  @override
  String get authErrFirstNameRequired => 'First name is required';

  @override
  String get authErrLastNameRequired => 'Last name is required';

  @override
  String get authErrEmailRequired => 'Email is required';

  @override
  String get authErrEmailInvalid => 'Enter a valid email address';

  @override
  String get authErrUsernameRequired => 'Username is required';

  @override
  String get authErrPasswordMismatch => 'Passwords do not match';

  @override
  String get authErrPasswordMinLength =>
      'Password must be at least 8 characters long';

  @override
  String get authErrBirthdateRequired => 'Select a date of birth';

  @override
  String get authErrBirthdateInvalid => 'Enter a valid date of birth';

  @override
  String get authErrCountryRequired => 'Select a country';

  @override
  String get authErrCityRequired => 'Select a city';

  @override
  String get authErrPhoneCodeRequired => 'Phone country code is required';

  @override
  String get authErrPhoneRequired => 'Phone number is required';

  @override
  String authErrPhoneDigits(int digits, String country) {
    return 'Phone number must have $digits digits for $country';
  }

  @override
  String get authErrSelectedCountry => 'the selected country';

  @override
  String get authErrAddressRequired => 'Address is required';

  @override
  String get authErrWeightRange => 'Weight must be between 30 and 300 kg';

  @override
  String get authErrGoalRequired => 'You must select a goal';

  @override
  String get authForgotHeader => 'PASSWORD RECOVERY';

  @override
  String get authForgotTitle => 'Forgot your password?';

  @override
  String get authForgotSubtitle =>
      'Don\'t worry. Enter your email address and we\'ll send you a secure link to reset it.';

  @override
  String get authForgotEmailLabel => 'EMAIL ADDRESS';

  @override
  String get authForgotEmailHint => 'you@email.com';

  @override
  String get authForgotEmailEmpty => 'Please enter your email address';

  @override
  String get authForgotEmailInvalid => 'Enter a valid email address';

  @override
  String get authForgotSendLink => 'Send recovery link';

  @override
  String get authForgotBackToLogin => 'Back to Sign In';

  @override
  String get authForgotResendSuccess => 'Recovery email resent successfully.';

  @override
  String get authForgotEmailSentBadge => 'EMAIL SENT';

  @override
  String get authForgotCheckInboxTitle => 'Check your inbox!';

  @override
  String authForgotCheckInboxSubtitle(String email) {
    return 'We sent a message to $email with a secure link to reset your password.';
  }

  @override
  String get authForgotLinkValidityTitle => 'Link validity:';

  @override
  String get authForgotLinkValidityDesc =>
      'For security reasons, the link will expire in 2 hours. If you don\'t see it in your main inbox, check your Spam folder.';

  @override
  String authForgotResendCountdown(int seconds) {
    return 'Resend in (${seconds}s)';
  }

  @override
  String get authForgotResendPrompt => 'Didn\'t receive the email? Resend';

  @override
  String get authForgotBackToSignIn => 'Back to Sign In';

  @override
  String get authResetHeader => 'RESET PASSWORD';

  @override
  String get authResetTitle => 'Create your new password';

  @override
  String get authResetSubtitle =>
      'Enter your new access password for your PyrosFit account.';

  @override
  String get authResetMissingToken =>
      'The link does not contain the required reset token or code.';

  @override
  String get authResetNewPasswordLabel => 'NEW PASSWORD';

  @override
  String get authResetMinLengthHint => 'At least 8 characters';

  @override
  String get authResetStrongPasswordHint =>
      'Include uppercase letters and numbers (recommended)';

  @override
  String get authResetConfirmPasswordLabel => 'CONFIRM PASSWORD';

  @override
  String get authResetPasswordsMatch => 'Matches';

  @override
  String get authResetRepeatPasswordHint => 'Repeat password';

  @override
  String get authResetUpdating => 'Updating password...';

  @override
  String get authResetButton => 'Reset Password';

  @override
  String get authResetRemembered => 'Remembered your password? ';

  @override
  String get authResetSuccessBadge => 'CHANGE CONFIRMED';

  @override
  String get authResetSuccessTitle => 'Password updated!';

  @override
  String get authResetSuccessSubtitle =>
      'Your PyrosFit account password has been changed successfully. You can now sign in with your new password.';

  @override
  String get authResetInvalidBadge => 'INVALID LINK';

  @override
  String get authResetInvalidTitle => 'Invalid or expired link';

  @override
  String get authResetInvalidDefault =>
      'The password reset link has expired (valid for 2 hours) or has already been used.';

  @override
  String get authResetRequestNewLink => 'Request a new link';

  @override
  String get authConfirmHeader => 'ACCOUNT ACTIVATION';

  @override
  String get authConfirmMissingToken =>
      'The link does not contain the required activation token or code.';

  @override
  String get authConfirmExpiredDefault =>
      'The activation link has expired or has already been used.';

  @override
  String get authConfirmValidatingTitle => 'Validating your account...';

  @override
  String get authConfirmValidatingSubtitle =>
      'We are verifying your activation link on our servers. This will only take a few seconds.';

  @override
  String get authConfirmProcessing => 'Processing secure confirmation';

  @override
  String get authConfirmSuccessBadge => 'Account Verified';

  @override
  String get authConfirmSuccessTitle => 'Your account has been verified!';

  @override
  String get authConfirmSuccessSubtitle =>
      'Your email address has been confirmed successfully. You can now sign in with your credentials and access your workouts.';

  @override
  String get authConfirmErrorBadge => 'Invalid Link';

  @override
  String get authConfirmErrorDefault24h =>
      'The activation link has expired (24-hour limit) or has already been used to verify your account.';

  @override
  String get authConfirmGoToLogin => 'Go to Sign In';

  @override
  String get authConfirmCreateNewAccount => 'Create a new account';

  @override
  String get homeTooltipWhatsNew => 'What\'s new in this version';

  @override
  String get homeTooltipTour => 'View interactive tour';

  @override
  String get homeMenuProfile => 'My Profile';

  @override
  String get homeMenuReleaseNotes => 'Release Notes History';

  @override
  String get dashboardGreeting => 'Hello,';

  @override
  String get dashboardRestDay => 'Rest Day';

  @override
  String get dashboardTourStreakTitle => 'Your Streak & Shields';

  @override
  String get dashboardTourStreakDesc =>
      'Track your consecutive training days, personal weight record, and use Ice Shields to protect your streak when resting.';

  @override
  String get dashboardTourRoutineTitle => 'Today\'s Routine';

  @override
  String get dashboardTourRoutineDesc =>
      'Tap here to jump directly into today\'s workout, log your reps, and record your personal bests.';

  @override
  String get dashboardTourActivityTitle => 'Workout History';

  @override
  String get dashboardTourActivityDesc =>
      'Review your previously completed sessions and track your consistency in the gym week by week.';

  @override
  String get dashboardRoutineCompleted => 'Routine completed ✅';

  @override
  String get dashboardCompleteTodayRoutine => 'Complete Today\'s Routine 💪';

  @override
  String get dashboardRecentActivity => 'RECENT ACTIVITY';

  @override
  String get dashboardNoRecentActivity => 'No recent activities yet';

  @override
  String get dashboardThisWeek => 'THIS WEEK';

  @override
  String get dashboardPlan => 'Plan';

  @override
  String get dashboardShieldActivated =>
      'Ice Shield activated! Your streak is protected against inactivity 🛡️❄️';

  @override
  String get dashboardShieldError =>
      'Could not use the ice shield. Please try again.';

  @override
  String get streakMaxWeight => 'Max Weight';

  @override
  String get streakIceShieldsTitle => 'Ice Shields 🛡️';

  @override
  String get streakIceShieldsDialogTitle => 'Ice Shields 🛡️❄️';

  @override
  String get streakIceShieldsHas => 'Protect your streak against a rest day';

  @override
  String get streakIceShieldsNone => 'You have no shields available right now';

  @override
  String streakIceShieldsAvail(int count) {
    return '$count avail.';
  }

  @override
  String streakDaysToNextTier(int days, String label, int percent) {
    return '$days days to $label · $percent%';
  }

  @override
  String streakMaxTier(String label) {
    return 'Max tier: $label 🔥';
  }

  @override
  String get streakTodayFocusPrefix => 'Today\'s focus: ';

  @override
  String streakTodayExercisesCount(int count) {
    return ' · $count exercises.';
  }

  @override
  String get streakDaysInARow => 'Days in a Row';

  @override
  String streakCelebrationTitle(int streak) {
    return 'Streak Increased to $streak days! 🔥';
  }

  @override
  String streakCelebrationSubtitle(String name) {
    return 'You\'re on fire, $name. Keep the flame alive tomorrow too.';
  }

  @override
  String get streakCelebrationButton => 'Let\'s go!';

  @override
  String get streakShieldHavePrefix => 'You have ';

  @override
  String streakShieldAvailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shields available',
      one: '1 shield available',
    );
    return '$_temp0';
  }

  @override
  String get streakShieldMiddle => '. Activating a shield ensures your ';

  @override
  String streakShieldDaysCount(int streak) {
    return '$streak-day';
  }

  @override
  String get streakShieldSuffix =>
      ' streak won\'t break if you can\'t train today or tomorrow.';

  @override
  String get streakShieldEmptyDesc =>
      'You have no shields left. Keep training and reaching new streak milestones to unlock more shields.';

  @override
  String get streakActivateShieldButton => 'Activate Shield 🛡️';

  @override
  String get coachPanelTag => 'COACH PANEL';

  @override
  String get coachRadarTitle => 'Dropout Risk Radar';

  @override
  String get coachRadarSubtitle =>
      'Spot students at risk of dropping out before losing them.';

  @override
  String get coachTourLibraryTitle => 'Technical Library & Videos';

  @override
  String get coachTourLibraryDesc =>
      'Manage your catalog of exercises, techniques, muscle groups, and demo videos for your students.';

  @override
  String get coachLibraryTag => 'TECHNICAL LIBRARY';

  @override
  String get coachLibraryTitle => 'Exercises & Videos';

  @override
  String get coachLibrarySubtitle =>
      'Manage techniques, muscle groups, and R2/YouTube videos';

  @override
  String get coachTourKpisTitle => 'Key Team Metrics';

  @override
  String get coachTourKpisDesc =>
      'Monitor your active students, average training streak, and high-risk athletes in real time.';

  @override
  String get coachKpiStudents => 'STUDENTS';

  @override
  String get coachKpiStudentsHint => 'tracked';

  @override
  String get coachKpiAvgStreak => 'AVG. STREAK';

  @override
  String get coachKpiAvgStreakHint => 'days per student';

  @override
  String get coachKpiHighRisk => 'HIGH RISK';

  @override
  String get coachKpiHighRiskHint => 'need contact';

  @override
  String get coachTourRadarTitle => 'Retention & Risk Radar';

  @override
  String get coachTourRadarDesc =>
      'Catch students who are about to lose their streak or have been inactive so you can motivate and retain them.';

  @override
  String get coachSearchStudentHint => 'Search student...';

  @override
  String get coachFilterAll => 'All';

  @override
  String get coachFilterHigh => '🔴 High Risk';

  @override
  String get coachFilterMedium => '🟡 Medium Risk';

  @override
  String get coachFilterLow => '🟢 Normal';

  @override
  String get coachNoSearchResults => 'No results for this search.';

  @override
  String get coachRiskHighBadge => '🔴 High Risk';

  @override
  String get coachRiskMediumBadge => '🟡 Medium Risk';

  @override
  String get coachRiskLowBadge => '🟢 Normal';

  @override
  String coachStreakDays(int streak) {
    return '$streak-day streak';
  }

  @override
  String get coachInactivity => 'Inactivity';

  @override
  String get coachContactButton => 'Contact';

  @override
  String get coachInvalidStudentId => 'Invalid student ID';

  @override
  String get coachDefaultCoachName => 'Your Coach';

  @override
  String get coachMotivationSendError =>
      'Could not send motivational message. Please try again.';

  @override
  String coachMotivationTransmitError(String error) {
    return 'Error sending message: $error';
  }

  @override
  String coachMotivationDefaultMessage(String firstName, int days) {
    return 'Hi $firstName! We noticed you haven\'t trained in $days days. Shall we schedule your next session? 💪🔥';
  }

  @override
  String get coachMotivationSentTitle => 'Message sent!';

  @override
  String get coachMotivationSentSubtitle =>
      'Notification sent to the student successfully.';

  @override
  String get coachMotivationDialogTitle => 'Motivational message';

  @override
  String coachMotivationDialogSubtitle(String name, String lastWorkout) {
    return 'Send to $name · $lastWorkout';
  }

  @override
  String get commonSeeMore => 'See more';

  @override
  String get commonSeeLess => 'See less';

  @override
  String get commonDays => 'days';

  @override
  String get commonOptional => '(optional)';

  @override
  String get streakTierSpark => 'Spark of Sparta';

  @override
  String get streakTierOlympic => 'Olympic Flame';

  @override
  String get streakTierHephaestus => 'Hephaestus Forge';

  @override
  String get streakTierPhoenix => 'Phoenix Fury';

  @override
  String get streakTierTitans => 'Titans\' Fire';

  @override
  String get exercisesTitle => 'Exercises & Videos';

  @override
  String get exercisesTourTooltip => 'View exercises tour';

  @override
  String get exercisesNewTooltip => 'New exercise';

  @override
  String get exercisesTourCreateTitle => 'Create Exercise';

  @override
  String get exercisesTourCreateDesc =>
      'Tap here to register new custom exercises with a technical demo video.';

  @override
  String get exercisesTourKpisTitle => 'Exercise Catalog';

  @override
  String get exercisesTourKpisDesc =>
      'See how many exercises you have registered in total and how many include a demo video.';

  @override
  String get exercisesKpiTotal => 'Total';

  @override
  String get exercisesKpiWithVideo => 'With Video';

  @override
  String get exercisesKpiWithoutVideo => 'No Video';

  @override
  String get exercisesTourSearchTitle => 'Smart Search';

  @override
  String get exercisesTourSearchDesc =>
      'Find any exercise instantly by searching its name, technique, or target muscle.';

  @override
  String get exercisesSearchHint => 'Search exercise, technique, or muscle...';

  @override
  String get exercisesTourFiltersTitle => 'Muscle Filters';

  @override
  String get exercisesTourFiltersDesc =>
      'Filter exercises by muscle group (Chest, Back, Legs...) or toggle to view only those with video.';

  @override
  String get exercisesOnlyVideo => 'With video only';

  @override
  String get exercisesEmptyTitle => 'No exercises found';

  @override
  String get exercisesEmptySubtitle =>
      'Try changing the filter or add a new technical exercise.';

  @override
  String get exercisesCreateNewButton => 'Create new exercise';

  @override
  String get exercisesDeleteDialogTitle => 'Delete exercise';

  @override
  String exercisesDeleteDialogMessage(String name) {
    return 'Are you sure you want to delete \"$name\"? This action cannot be undone.';
  }

  @override
  String get exercisesDeleteSuccess => 'Exercise deleted successfully';

  @override
  String get exercisesDeleteError =>
      'Could not delete the exercise (it may be assigned to an active routine)';

  @override
  String get exerciseBadgeCustom => 'Custom';

  @override
  String get exerciseBadgeBaseLibrary => 'Base library';

  @override
  String get exerciseNoDescription => 'No technical description recorded.';

  @override
  String get exerciseWatchVideo => 'Watch video';

  @override
  String get exerciseEditTooltip => 'Edit exercise';

  @override
  String get exerciseDeleteTooltip => 'Delete exercise';

  @override
  String get exerciseReadOnly => 'Read-only';

  @override
  String get exerciseFormPickVideoError => 'Error selecting video';

  @override
  String get exerciseFormAdminOnlyGeneralError =>
      'Only an administrator can edit general exercises.';

  @override
  String get exerciseFormUpdatedSuccess => 'Exercise updated';

  @override
  String get exerciseFormCreatedSuccess => 'Exercise created successfully';

  @override
  String get exerciseFormSaveServerError =>
      'Error saving exercise on the server';

  @override
  String exerciseFormErrorWithDetail(String error) {
    return 'Error: $error';
  }

  @override
  String get exerciseFormEditGeneralTitle => 'Edit General Exercise';

  @override
  String get exerciseFormEditTitle => 'Edit Exercise';

  @override
  String get exerciseFormNewTitle => 'New Exercise';

  @override
  String get exerciseFormEditGeneralSubtitle =>
      'Update the details and demo video for this general exercise visible to all coaches.';

  @override
  String get exerciseFormDefaultSubtitle =>
      'Register the exercise and add a demo video for your students.';

  @override
  String get exerciseFormNameLabel => 'Exercise Name *';

  @override
  String get exerciseFormNameRequired => 'Name is required';

  @override
  String get exerciseFormMuscleGroupLabel => 'Muscle Group';

  @override
  String get exerciseFormDemoVideoLabel => 'Demo Video';

  @override
  String get exerciseFormUploadVideoTab => 'Upload Video';

  @override
  String get exerciseFormKeepCurrentVideo => 'Keep current video';

  @override
  String get exerciseFormPickFromGallery => 'Select video from gallery';

  @override
  String get exerciseFormSupportedFormats =>
      'Supported formats: MP4, MOV, WEBM (up to 50MB)';

  @override
  String get exerciseFormChangeVideo => 'Change';

  @override
  String get exerciseFormChooseVideo => 'Choose';

  @override
  String get exerciseFormUploadingFallback => 'Uploading to Cloudflare R2...';

  @override
  String get exerciseUploadStatusRequesting =>
      'Requesting access to Cloudflare R2...';

  @override
  String get exerciseUploadStatusUploading =>
      'Uploading video to Cloudflare R2...';

  @override
  String get exerciseUploadStatusSuccess => 'Video uploaded successfully!';

  @override
  String get exerciseUploadStatusError => 'Error uploading video';

  @override
  String get exerciseFormYoutubeLabel => 'YouTube Link';

  @override
  String get exerciseFormDescLabel => 'Description / Recommended technique';

  @override
  String get exerciseFormDescHint => 'Explain posture, breathing, or tips...';

  @override
  String get exerciseFormPublishGeneralTitle => 'Publish as general exercise';

  @override
  String get exerciseFormPublishGeneralSubtitle => 'Visible to all coaches';

  @override
  String get exerciseFormSaveChanges => 'Save Changes';

  @override
  String get exerciseFormCreateButton => 'Create Exercise';

  @override
  String get exerciseVideoNoSource =>
      'No video link or file is available for this exercise.';

  @override
  String exerciseVideoYoutubeError(String error) {
    return 'Error loading YouTube player: $error';
  }

  @override
  String get exerciseVideoPlaybackError =>
      'Could not play the video. Check your internet connection or file format.';

  @override
  String get exerciseVideoWatchOnYoutube => 'Watch directly on YouTube';

  @override
  String get exerciseVideoTechniqueTitle => 'Technique & execution';

  @override
  String get exerciseVideoCopyLink => 'Copy video link';

  @override
  String get exerciseVideoLinkCopied => 'Link copied to clipboard';

  @override
  String get exerciseVideoLoadingPlayer => 'Loading video player...';

  @override
  String get exerciseVideoOpenYoutube => 'Open in YouTube';

  @override
  String get exerciseVideoUnavailable => 'Video unavailable';

  @override
  String get exerciseVideoBadgeNoVideo => 'No video';

  @override
  String get exerciseVideoBadgeHd => 'HD Video';

  @override
  String get exerciseVideoSelectorTitle => 'DEMO VIDEO';

  @override
  String get exerciseVideoSelectorWebLinkTab => 'Web Link';

  @override
  String get exerciseVideoSelectorUrlHint =>
      'https://youtube.com/watch?v=... or .mp4 link';

  @override
  String get exerciseVideoSelectorYoutubeDetected => 'YouTube Detected';

  @override
  String get exerciseVideoSelectorDirectCompatible =>
      'Compatible direct video (.mp4 / .mov / .webm)';

  @override
  String get exerciseVideoSelectorTapToSelect =>
      'Tap to select a video from your device';

  @override
  String get exerciseVideoSelectorSupportedMax =>
      'Supported formats: MP4, MOV, WEBM (max. 50MB)';

  @override
  String get exerciseVideoSelectorReadyR2 => 'Ready to upload to Cloudflare R2';

  @override
  String get exerciseVideoSelectorRemoveTooltip => 'Remove video';

  @override
  String exerciseVideoSelectorUploadingPct(String percent) {
    return 'Uploading video: $percent%';
  }

  @override
  String get exerciseVideoSelectorTooLarge =>
      'The file exceeds the 50MB limit. Choose a smaller one or use YouTube.';

  @override
  String get exerciseVideoSelectorInvalidFormat =>
      'Unsupported format (.mp4, .mov, .webm only).';

  @override
  String exerciseVideoSelectorPickError(String error) {
    return 'Error selecting video: $error';
  }

  @override
  String get quickExerciseTitle => 'Quick create exercise';

  @override
  String get quickExerciseSubtitle =>
      'Create a new exercise to assign it immediately to this client.';

  @override
  String get quickExerciseMuscleGroupLabel => 'MUSCLE GROUP';

  @override
  String get quickExerciseNameLabel => 'EXERCISE NAME';

  @override
  String get quickExerciseNameHint => 'E.g. Incline dumbbell press';

  @override
  String get quickExerciseNameRequired => 'Enter a name for the exercise';

  @override
  String get quickExerciseDescLabel => 'DESCRIPTION (OPTIONAL)';

  @override
  String get quickExerciseDescHint => 'Exercise instructions or notes';

  @override
  String get quickExerciseSelectMuscleError => 'Select a muscle group';

  @override
  String get quickExerciseCreateError =>
      'Could not create the exercise. Please try again.';

  @override
  String quickExerciseCreateErrorDetail(String error) {
    return 'Error creating exercise: $error';
  }

  @override
  String get quickExerciseSaveButton => 'Save exercise';

  @override
  String get rankingTitle => 'PODIUM & RANKING';

  @override
  String get rankingTourTooltip => 'View ranking tour';

  @override
  String get rankingSubtitleIndependent =>
      'Climb the global PyrosFit athlete leaderboard.';

  @override
  String get rankingSubtitleTeam =>
      'Compete with your team and climb the global PyrosFit leaderboard.';

  @override
  String get rankingScopeTeam => 'Your Coach / Team';

  @override
  String get rankingScopeGlobal => 'Global PyrosFit';

  @override
  String get rankingCoachLabelTeam => 'Your Team';

  @override
  String get rankingCoachLabelGlobal => 'Global';

  @override
  String get rankingTourMetricsTitle => 'Competition Metrics';

  @override
  String get rankingTourMetricsDesc =>
      'Compare your performance by Active Streak, Points, or All-Time Best, and adjust the evaluation period.';

  @override
  String get rankingMetricCurrentStreak => 'Current streak';

  @override
  String get rankingMetricPoints => 'Points';

  @override
  String get rankingMetricLongestStreak => 'All-time best';

  @override
  String get rankingPeriodWeek => 'Week';

  @override
  String get rankingPeriodMonth => 'Month';

  @override
  String get rankingPeriodSeason => 'Season';

  @override
  String get rankingTourPodiumTitle => 'Athletes Podium';

  @override
  String get rankingTourPodiumDesc =>
      'The 3 most consistent athletes lead the podium with badges and crowns of honor.';

  @override
  String get rankingTourMyPositionTitle => 'Your Current Position';

  @override
  String get rankingTourMyPositionDesc =>
      'See your exact position on the board, your score, and the gap needed to climb to the next spot.';

  @override
  String get rankingEmptySearch => 'No students found in this leaderboard.';

  @override
  String rankingPodiumHeader(String period) {
    return 'PODIUM · $period';
  }

  @override
  String get rankingYourRank => 'YOUR RANK';

  @override
  String rankingGapToReach(String value, String unit, String name) {
    return '$value $unit to catch $name';
  }

  @override
  String get rankingOnTop => 'You\'re at the top! Defend your spot.';

  @override
  String get rankingYouBadge => 'YOU';

  @override
  String rankingDefaultStudentName(int id) {
    return 'Student #$id';
  }

  @override
  String get commonGenericRetryError => 'An error occurred, please try again.';

  @override
  String get commonTodayUpper => 'TODAY';

  @override
  String get commonDone => 'Done';

  @override
  String get commonCompleted => 'Completed';

  @override
  String get commonCopy => 'Copy';

  @override
  String get commonDuplicate => 'Duplicate';

  @override
  String get commonPlay => 'Play';

  @override
  String get restTimerReady => 'READY!';

  @override
  String get restTimerPaused => 'PAUSED';

  @override
  String get restTimerRest => 'REST';

  @override
  String get restInputDefaultLabel => 'Rest';

  @override
  String get restInputFixedLabel => 'Rest (Fixed)';

  @override
  String get restInputPresetsTitle => 'Suggested rest times';

  @override
  String get restInputHint => 'E.g. 90s, 1:30';

  @override
  String get restInputPresetsTooltip => 'Rest presets';

  @override
  String inputEquivalentTo(String value) {
    return 'Equals: $value';
  }

  @override
  String get weightInputDefaultLabel => 'Weight';

  @override
  String get weightInputPresetsTitle => 'Common suggested weights';

  @override
  String get weightInputPresetsTooltip => 'Suggested weights';

  @override
  String get weightInputHintLbs => 'E.g. 45';

  @override
  String get weightInputHintKg => 'E.g. 20';

  @override
  String get weeklyRoutineTourNavTitle => 'Weekly Navigation';

  @override
  String get weeklyRoutineTourNavDesc =>
      'Use the arrows to explore routines from previous weeks or check upcoming plans.';

  @override
  String get weeklyRoutineThisWeek => 'This Week';

  @override
  String weeklyRoutineWeekOf(String date) {
    return 'Week of $date';
  }

  @override
  String get weeklyRoutineTourTooltip => 'View weekly routine tour';

  @override
  String get weeklyRoutineTourProgramTitle => 'Your Training Plan';

  @override
  String get weeklyRoutineTourProgramDesc =>
      'Your routine is organized here day by day. Tap any day to log your exercises.';

  @override
  String get weeklyRoutineProgramTag => 'YOUR PROGRAM';

  @override
  String get weeklyRoutineTitle => 'Weekly routine';

  @override
  String get weeklyRoutineSubtitle =>
      'Tap any day to view exercises, log your session, and check history.';

  @override
  String get weeklyRoutineTourGridTitle => 'Routine Days & Muscles';

  @override
  String get weeklyRoutineTourGridDesc =>
      'Each card shows the target muscle group (e.g., Chest, Legs, or Rest) and a green check once completed.';

  @override
  String weeklyRoutineExercisesShort(int count) {
    return '$count ex.';
  }

  @override
  String get dailyRoutineBackToWeek => 'Back to week';

  @override
  String get dailyRoutineRestFinished =>
      'Rest complete! Ready for your next set 🔥';

  @override
  String dailyRoutineExercisesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '1 exercise',
    );
    return '$_temp0';
  }

  @override
  String get dailyRoutineAddExercise => 'Add exercise';

  @override
  String get dailyRoutineAddExerciseToday => 'Add exercise to this day';

  @override
  String get dailyRoutineRestMessage =>
      'Recovery is part of training. Stay hydrated, sleep well, and move gently.';

  @override
  String dailyRoutineSupersetHeader(String tag) {
    return 'SUPERSET #$tag';
  }

  @override
  String get dailyRoutineSupersetSubtitle =>
      'Complete 1 set of each exercise before resting';

  @override
  String get dailyRoutineSupersetSingleRest => 'Single rest at the end';

  @override
  String get dailyRoutineAllCompleted =>
      'Routine completed! You finished all exercises for today. Streak and progress updated 🔥';

  @override
  String get dailyRoutineExerciseCompleted =>
      'Exercise completed! Progress saved 💪';

  @override
  String get dailyRoutineExerciseCompleteError => 'Error finishing exercise';

  @override
  String dailyRoutineSupersetBadge(String tag, int order, int total) {
    return 'Superset #$tag • Exercise $order of $total';
  }

  @override
  String get dailyRoutineSupersetFirst => '1st in superset';

  @override
  String get dailyRoutineSupersetLast => 'Round closer (Starts rest)';

  @override
  String dailyRoutineSetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets',
      one: '1 set',
    );
    return '$_temp0';
  }

  @override
  String dailyRoutineWatchTechnique(String name) {
    return 'Watch technique for $name';
  }

  @override
  String get dailyRoutineLockPrevSet =>
      'Complete your previous set in this exercise';

  @override
  String dailyRoutineLockPriorExercise(int setNumber, String exerciseName) {
    return 'Complete Set #$setNumber of $exerciseName first';
  }

  @override
  String dailyRoutineLockPrevRound(String exerciseName, int setNumber) {
    return 'Complete the previous round on $exerciseName before starting Set #$setNumber';
  }

  @override
  String get dailyRoutineLockStandard =>
      'Complete the previous set before continuing';

  @override
  String dailyRoutineTimerCombinedLabel(String round) {
    return 'Combined Rest • Round #$round';
  }

  @override
  String dailyRoutineTimerSetLabel(String name, String setNumber) {
    return '$name • Set #$setNumber';
  }

  @override
  String dailyRoutineSupersetNextNamed(String name, String orderLabel) {
    return 'Set completed! Move straight to $name ($orderLabel) with no rest ⚡';
  }

  @override
  String dailyRoutineSupersetExerciseOrder(int order) {
    return 'Exercise #$order';
  }

  @override
  String get dailyRoutineSupersetNextWord => 'next';

  @override
  String get dailyRoutineSupersetNextGeneric =>
      'Set completed! Move straight to the next exercise in the superset ⚡';

  @override
  String dailyRoutineSupersetRoundDone(int seconds) {
    return 'Superset round completed! Starting ${seconds}s rest 🔥';
  }

  @override
  String get dailyRoutineSetUpdateError => 'Error updating set';

  @override
  String get dailyRoutineNotesHeader => 'NOTES (Optional)';

  @override
  String get dailyRoutineNotesHint => 'How did the weight feel?';

  @override
  String get dailyRoutineRestInProgress => 'Rest in progress...';

  @override
  String get dailyRoutineFinishExercise => 'Finish Exercise';

  @override
  String dailyRoutineSetNumber(int number) {
    return 'Set #$number';
  }

  @override
  String get dailyRoutineSetLockedTooltip =>
      'Locked until the previous set is completed';

  @override
  String get dailyRoutineSetDirect => 'Straight';

  @override
  String dailyRoutineSetSingleRest(int seconds) {
    return 'Single: ${seconds}s';
  }

  @override
  String get dailyRoutineSetTarget => 'Target:';

  @override
  String get dailyRoutineSetRepsAchieved => 'Reps completed';

  @override
  String get dailyRoutineSetWeightAchieved => 'Weight lifted (kg)';

  @override
  String get dailyRoutineSetMustCompletePrev =>
      'You must complete the previous set before continuing';

  @override
  String get dailyRoutineSetRestRunningToast =>
      'Rest in progress. Wait for the timer to finish or close it.';

  @override
  String get routineDraftCleared =>
      'Draft cleared: Exercise fields have been reset';

  @override
  String routineSetCopiedToast(String reps, String weight) {
    return 'Set copied: $reps reps • $weight';
  }

  @override
  String get routineSetDuplicatedToast =>
      'Set duplicated: A copy was added at the top';

  @override
  String get routineSetPastedToast => 'Set pasted: Copied set added at the top';

  @override
  String get routineSelectExerciseError => 'Select an exercise to add';

  @override
  String get routineAddExerciseError =>
      'Could not add the exercise to the routine.';

  @override
  String get routineAddExerciseTitle => 'ADD EXERCISE';

  @override
  String get routineExerciseLabel => 'EXERCISE';

  @override
  String get routineSelectExerciseHint => 'Select an exercise';

  @override
  String get routineCreateExerciseLink =>
      'Can\'t find the exercise? Create new';

  @override
  String get routineSupersetQuestion => 'Is this a Superset?';

  @override
  String get routineSupersetDesc =>
      'Perform this exercise back-to-back with others in the same round with no rest in between.';

  @override
  String get routineSupersetSelectBlock => 'SELECT SUPERSET BLOCK';

  @override
  String routineSupersetChip(String tag, int count) {
    return 'Superset #$tag ($count ex.)';
  }

  @override
  String routineSupersetNewChip(String tag) {
    return '+ New Superset (#$tag)';
  }

  @override
  String routineSupersetOrderBadge(String tag, int order) {
    return '#$tag • Exercise #$order';
  }

  @override
  String routineSupersetLinkedTitle(String tag) {
    return 'Linked to existing Superset #$tag';
  }

  @override
  String routineSupersetLinkedDesc(String name, String rest) {
    return 'Rest synced with the 1st exercise ($name): ${rest}s';
  }

  @override
  String get routineSupersetFirstExFallback => 'Exercise #1';

  @override
  String routineSupersetSingleRestTitle(String tag) {
    return 'Single Rest for Superset #$tag';
  }

  @override
  String get routineSupersetCombinedRestLabel =>
      'Single rest for the combined round';

  @override
  String routineSetsHeader(int count) {
    return 'SETS ($count)';
  }

  @override
  String get routineAddSetTop => 'Add set (top)';

  @override
  String routinePasteSetButton(String reps, String weight) {
    return 'Paste set ($reps reps • $weight)';
  }

  @override
  String get routineDeleteSetTooltip => 'Delete set';

  @override
  String get routineNotesInstructionsLabel => 'Notes / Instructions (optional)';

  @override
  String get routineNotesInstructionsHint =>
      'E.g. Control the eccentric for 3 seconds';

  @override
  String get routineClearFields => 'Clear fields';

  @override
  String get routineSavingExercise => 'Saving exercise...';

  @override
  String get routineAddExerciseSubmit => 'Add Exercise to Routine';

  @override
  String get clinicalNotRecorded => 'Not recorded';

  @override
  String get clinicalNotRecordedFem => 'Not recorded';

  @override
  String get clinicalNotSpecified => 'Not specified';

  @override
  String get clinicalNotSpecifiedFem => 'Not specified';

  @override
  String clinicalAgeYears(int age) {
    return '$age yrs';
  }

  @override
  String get bmiUnderweight => 'Underweight';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOverweight => 'Overweight';

  @override
  String get bmiObesity => 'Obesity';

  @override
  String get activitySedentary => 'Sedentary (Little or no exercise)';

  @override
  String get activityLight => 'Light (1-3 days/week)';

  @override
  String get activityModerate => 'Moderate (3-5 days/week)';

  @override
  String get activityVeryActive => 'Very Active (6-7 days/week)';

  @override
  String get activityExtraActive => 'Athlete / Intense (Double session)';

  @override
  String get expWithExperience => 'With prior experience';

  @override
  String get expBeginner => 'Beginner';

  @override
  String get expBeginnerDetail => 'Beginner (< 6 months)';

  @override
  String get expNoviceDetail => 'Novice (6m - 1 year)';

  @override
  String get expIntermediateDetail => 'Intermediate (1 - 3 years)';

  @override
  String get expAdvancedDetail => 'Advanced (> 3 years)';

  @override
  String get clinicalLoading => 'Loading clinical & anthropometric profile…';

  @override
  String get clinicalCardTitle => 'CLINICAL & ANTHROPOMETRIC PROFILE';

  @override
  String get clinicalHealthAlert => 'HEALTH ALERT';

  @override
  String clinicalQuickStats(
      String weight, String height, String bmi, String category) {
    return '$weight · $height · BMI $bmi ($category)';
  }

  @override
  String get clinicalMetricsTitle => 'ANTHROPOMETRIC METRICS';

  @override
  String get clinicalMetricWeight => 'WEIGHT';

  @override
  String get clinicalMetricHeight => 'HEIGHT';

  @override
  String get clinicalMetricBodyFat => 'BODY FAT %';

  @override
  String get clinicalMetricBmiWho => 'BMI (WHO)';

  @override
  String get clinicalMetricLeanMass => 'LEAN MASS';

  @override
  String get clinicalMetricFatMass => 'FAT MASS';

  @override
  String get clinicalMetricBmr => 'BASAL METABOLIC RATE';

  @override
  String get clinicalMetricTdee => 'DAILY EXPENDITURE (TDEE)';

  @override
  String get clinicalSportsProfileTitle => 'SPORTS PROFILE';

  @override
  String get clinicalMainGoal => 'Main Goal:';

  @override
  String get clinicalActivityLevel => 'Activity Level:';

  @override
  String get clinicalFitnessExperience => 'Fitness Experience:';

  @override
  String get clinicalMedicalSectionTitle => 'MEDICAL CONDITIONS & SAFETY';

  @override
  String get clinicalDiagnosedCondition => 'Diagnosed Medical Condition:';

  @override
  String get clinicalRegisteredAllergies => 'Registered Allergies:';

  @override
  String get clinicalStudentNotes => 'Student General Notes:';

  @override
  String get clientsLoadError =>
      'An error occurred while loading the client list.';

  @override
  String get clientsCreateExerciseError =>
      'An error occurred while creating the exercise.';

  @override
  String get clientsSubtitle =>
      'Search for a client and open their routine to review or adjust it.';

  @override
  String get clientsTourSearchTitle => 'Student Search';

  @override
  String get clientsTourSearchDesc =>
      'Quickly filter your students by name, fitness status, or goal to view their profiles.';

  @override
  String get clientsSearchHint => 'Search by name or goal...';

  @override
  String get clientsEmpty => 'No clients found.';

  @override
  String get clientsTourListTitle => 'Management & Schedules';

  @override
  String get clientsTourListDesc =>
      'Select a student to access their daily exercise schedule, clinical history, and routine customization.';

  @override
  String get clientsGoalUndefined => 'GOAL NOT SET';

  @override
  String get clientRoutinesTitle => 'Client Schedule';

  @override
  String get clientRoutinesTourHeaderTitle => 'Student Profile';

  @override
  String get clientRoutinesTourHeaderDesc =>
      'View student details and access their body metrics and goal settings.';

  @override
  String get clientRoutinesStudentTag => 'STUDENT';

  @override
  String get clientRoutinesAdjustTooltip => 'Adjust client and student metrics';

  @override
  String get clientRoutinesTourClinicalTitle => 'Clinical History';

  @override
  String get clientRoutinesTourClinicalDesc =>
      'Review conditions, injuries, and health alerts before prescribing training loads.';

  @override
  String get clientRoutinesTourControlsTitle => 'Planning & Calendar';

  @override
  String get clientRoutinesTourControlsDesc =>
      'Pick a date on the calendar and create new personalized routines for this student.';

  @override
  String get clientRoutinesNewButton => 'New Routine';

  @override
  String get clientRoutinesTourListTitle => 'Scheduled Exercises';

  @override
  String get clientRoutinesTourListDesc =>
      'View the list of exercises assigned for the day. Edit reps, sets, or delete them anytime.';

  @override
  String get clientRoutinesEmptyTitle => 'No scheduled routines';

  @override
  String get clientRoutinesEmptySubtitle =>
      'No exercises scheduled for the selected day.';

  @override
  String get clientRoutinesCreatedSuccess => 'Routine created successfully';

  @override
  String get clientEditReasonRequired =>
      'You must enter a reason or justification for the adjustment.';

  @override
  String clientEditSavedSuccess(String name) {
    return 'Changes saved for $name';
  }

  @override
  String get clientEditSaveError =>
      'Could not save the streak adjustment. Please try again.';

  @override
  String get clientEditDefaultGoal => 'Personalized training';

  @override
  String get clientEditBackToRoutines => 'Back to routines';

  @override
  String get clientEditPanelTag => 'EDIT PANEL';

  @override
  String get clientEditActivePlanBadge => 'ACTIVE PLAN';

  @override
  String get clientEditMetricsTitle => 'Student metrics';

  @override
  String get clientEditMetricsSubtitle =>
      'Adjust streaks and shields for gamification.';

  @override
  String get clientEditCurrentStreakLabel => 'CURRENT STREAK';

  @override
  String get clientEditCurrentStreakHint => 'Active days';

  @override
  String get clientEditLongestStreakLabel => 'LONGEST STREAK';

  @override
  String get clientEditLongestStreakHint => 'All-time best';

  @override
  String get clientEditShieldsLabel => 'SHIELDS';

  @override
  String get clientEditShieldsHint => 'Available';

  @override
  String get clientEditReasonLabel => 'ADJUSTMENT REASON ';

  @override
  String get clientEditReasonHint =>
      'Write the reason or justification for the adjustment...';

  @override
  String get clientEditReasonHelper =>
      'Required. It will be recorded in the student\'s change audit log.';

  @override
  String get clientEditSaving => 'Saving...';

  @override
  String get clientEditPreviewTitle => 'PREVIEW';

  @override
  String get clientEditRegisteredReason => 'RECORDED REASON';

  @override
  String get routineCardCompletedBadge => 'COMPLETED';

  @override
  String routineCardSupersetBadge(String tag, int order, int total) {
    return 'Superset #$tag • $order of $total';
  }

  @override
  String get routineCardClientComment => 'Client comment:';

  @override
  String routineCardSetsTitle(int count) {
    return 'Sets ($count)';
  }

  @override
  String routineCardSetsProgress(int completed, int total) {
    return '$completed of $total completed';
  }

  @override
  String get routineCardSupersetPartners => 'Exercises in this superset:';

  @override
  String get routineCardTargetLabel => 'Target';

  @override
  String get routineCardSetDone => 'Done';

  @override
  String get routineCardSetPending => 'Pending';

  @override
  String routineCardClientDid(String reps, String weight) {
    return 'Client performed: $reps reps • $weight';
  }

  @override
  String get routineCardDeleteTitle => 'Delete routine';

  @override
  String routineCardDeleteConfirm(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get routineFormUpdateTitle => 'Update Routine';

  @override
  String get routineFormSelectMuscleHint => 'Select muscle group';

  @override
  String routineFormExerciseCreatedSelected(String name) {
    return 'Exercise \"$name\" created and selected';
  }

  @override
  String get routineFormSelectExerciseHint => 'Select exercise';

  @override
  String get routineFormAssignedDateLabel => 'ASSIGNED DATE';

  @override
  String get routineFormSupersetTitle => 'Superset';

  @override
  String get routineFormSupersetShortDesc =>
      'Combine exercises with no rest between them.';

  @override
  String get routineFormSupersetIdLabel => 'SUPERSET (IDENTIFIER)';

  @override
  String routineFormSupersetJoinOption(String tag, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '1 exercise',
    );
    return 'Join Superset #$tag ($_temp0)';
  }

  @override
  String routineFormSupersetNewOption(String tag) {
    return 'New Superset #$tag';
  }

  @override
  String get routineFormSupersetRestInherited =>
      'SUPERSET REST (Inherited from existing superset)';

  @override
  String get routineFormSupersetRestEnd =>
      'REST AFTER COMPLETING FULL SUPERSET';

  @override
  String get routineFormSupersetRoundRestLabel => 'Round rest';

  @override
  String routineFormSupersetJoinInfo(int order, String tag, String rest) {
    return 'This exercise will be added as #$order in superset #$tag. Rest will be ${rest}s after completing the full round.';
  }

  @override
  String get routineFormSupersetNewInfo =>
      'Combined exercises are performed back-to-back with no rest. The rest timer will start only after finishing the last exercise in the round.';

  @override
  String get routineFormCoachNotesLabel => 'COACH NOTES';

  @override
  String get routineFormCoachNotesHint => 'Instructions or recommendations...';

  @override
  String get routineFormSetsTitle => 'SETS';

  @override
  String get routineFormSetPastedTop => 'New set pasted at the top';

  @override
  String get routineFormPasteNew => 'Paste new';

  @override
  String get routineFormAddSet => 'Add Set';

  @override
  String routineFormSetIndex(int number) {
    return 'Set $number';
  }

  @override
  String get routineFormCreateButton => 'Create Routine';

  @override
  String get routineFormSelectBothError => 'Select a muscle group and exercise';

  @override
  String get routineFormIncompleteSetsError => 'Complete all set fields';

  @override
  String get routineFormUpdatedSuccess => 'Routine updated successfully';

  @override
  String get legalDocTitle => 'Legal Documentation';

  @override
  String get legalOfficialBadge => 'OFFICIAL DOCUMENTATION';

  @override
  String get legalEffectiveDateLabel => 'Effective: August 2026';

  @override
  String get legalEffectiveDateFull => 'Effective: August 2026';

  @override
  String get legalHeaderTitle => 'Terms, Privacy & Medical Disclaimer';

  @override
  String get legalHeaderSubtitle =>
      'Access regulations, user duties, health liability waiver, and data protection for our Gente Fit community.';

  @override
  String get legalTabTerms => '1. Terms of Use';

  @override
  String get legalTabPrivacyFull => '2. Privacy Policy';

  @override
  String get legalTabPrivacyShort => '2. Privacy';

  @override
  String get legalDialogIntroTerms =>
      'Welcome to PYROSFIT. These Terms and Conditions govern access to and use of our mobile application for our Gente Fit community.';

  @override
  String get legalDialogIntroPrivacy =>
      'At PYROSFIT, we deeply value our community\'s privacy. This policy describes how we collect, use, and protect your information.';

  @override
  String get legalFullPageButton => 'Full page';

  @override
  String get legalAcceptButton => 'Accept';

  @override
  String get legalSupportCardTitle => 'Legal questions or inquiries?';

  @override
  String legalSupportCardEmail(String email) {
    return 'Write to us at $email';
  }

  @override
  String legalFooterCopyright(int year) {
    return '© $year PyrosFit by GeekSolutions. All rights reserved.';
  }

  @override
  String get legalMedicalTitle => '1.3 Medical Disclaimer';

  @override
  String get legalMedicalImportantBadge => 'IMPORTANT';

  @override
  String get legalMedicalNotDoctorsLabel =>
      'We are not medical professionals: ';

  @override
  String get legalMedicalNotDoctorsBody =>
      'PYROSFIT\'s content, routines, and tools are for informational and motivational purposes only. They do not constitute medical advice, diagnosis, or treatment.';

  @override
  String get legalMedicalConsultLabel => 'Prior consultation: ';

  @override
  String get legalMedicalConsultBody =>
      'You should consult a physician before starting training programs or making dietary changes, especially if you have pre-existing conditions.';

  @override
  String get legalMedicalUserRiskLabel => 'User risk: ';

  @override
  String get legalMedicalUserRiskBody =>
      'Performing the routines is at your own risk. PYROSFIT assumes no liability for injuries resulting from the exercises.';

  @override
  String get releaseNotesScreenTitle => 'RELEASE HISTORY';

  @override
  String get releaseNotesCurrentBadge => 'CURRENT';

  @override
  String get releaseNotesWhatsNewHeader => 'WHAT\'S NEW';

  @override
  String get releaseNotesGotItTrain => 'GOT IT, LET\'S TRAIN!';

  @override
  String get releaseTypeFeature => 'NEW';

  @override
  String get releaseTypeImprovement => 'IMPROVEMENT';

  @override
  String get releaseTypeFix => 'FIX';

  @override
  String get releaseTypeUi => 'DESIGN';

  @override
  String get releaseTypePerformance => 'PERFORMANCE';

  @override
  String get releaseAudienceAll => 'ALL';

  @override
  String get releaseAudienceStudent => 'CLIENT';

  @override
  String get releaseAudienceCoach => 'COACH';

  @override
  String get profileUnauthorized => 'Unauthorized';

  @override
  String get profileAppBarTitle => 'PROFILE';

  @override
  String get profileMyStudents => 'My Students';

  @override
  String get profileCoachDefaultName => 'Coach';

  @override
  String get profileCoachDefaultBio =>
      'Train with purpose. Progress without excuses.';

  @override
  String get profileTourCoachHeroTitle => 'Identity & Cover';

  @override
  String get profileTourCoachHeroDesc =>
      'Customize your cover, profile photo, and public slogan visible to all your students.';

  @override
  String get profileTourCoachKpisTitle => 'Impact Metrics';

  @override
  String get profileTourCoachKpisDesc =>
      'Monitor at a glance your assigned students, active students, and those needing priority follow-up.';

  @override
  String get profileTourCoachTabsTitle => 'Coach Tools';

  @override
  String get profileTourCoachTabsDesc =>
      'Access your quick invite link and QR code, coaching brand details, and account settings.';

  @override
  String get profileTabMyBrand => 'My Brand';

  @override
  String get profileTabLinkQr => 'Link & QR';

  @override
  String get profileTabAccount => 'Account';

  @override
  String get profileTabMetrics => 'Metrics';

  @override
  String get profileTabGoals => 'Goals';

  @override
  String get profileCoachBannerPlaceholder => 'COACH COVER';

  @override
  String get profileChangeCover => 'Change cover';

  @override
  String get profileUploadCover => 'Upload cover';

  @override
  String get profileCertifiedCoachBadge => 'CERTIFIED COACH';

  @override
  String get profileCancelEdit => 'Cancel editing';

  @override
  String get profileEditProfile => 'Edit Profile';

  @override
  String get profileAboutMyBrand => 'About my brand';

  @override
  String get profileEditingInfoBadge => 'Editing info';

  @override
  String get profileSloganBioLabel => 'SLOGAN / BIO';

  @override
  String get profileNoBioRecorded => 'No slogan or bio recorded.';

  @override
  String get profileCertificationsLabel => 'CERTIFICATIONS';

  @override
  String get profileNoCertifications => 'No certifications recorded.';

  @override
  String get profileSubStatSessionsWeek => 'Sessions/wk';

  @override
  String get profileSubStatRetention => 'Retention';

  @override
  String get profileSubStatAvgStreak => 'Avg streak';

  @override
  String get profileBioHint =>
      'e.g., Train with purpose. Progress without excuses.';

  @override
  String get profileCertificationsEditLabel =>
      'CERTIFICATIONS (COMMA-SEPARATED)';

  @override
  String get profileCertificationsHint =>
      'Personal Trainer, Sports Nutrition, CrossFit L1';

  @override
  String get profileTagPreviewLabel => 'TAG PREVIEW:';

  @override
  String get profileYearsExperienceLabel => 'YEARS OF EXPERIENCE';

  @override
  String get profileYearsExperienceHint => 'e.g., 5';

  @override
  String get profileYearsExperienceHelper =>
      'Years of experience working as a coach.';

  @override
  String get profileAccessCodeTitle => 'Access code';

  @override
  String get profileGeneratingQr => 'Generating QR...';

  @override
  String get profileQrInstructions =>
      'Show this QR code to your students or share the direct link so they can join your team.';

  @override
  String get profileLinkCopiedButton => 'Link copied!';

  @override
  String get profileCopyRegisterLink => 'Copy registration link';

  @override
  String get profileTourStudentHeroTitle => 'Your Key Indicators';

  @override
  String get profileTourStudentHeroDesc =>
      'Quickly view your Age, Weight, Height (in m and cm), and WHO-classified BMI indicator.';

  @override
  String get profileDefaultUserName => 'User';

  @override
  String get profileStatAge => 'Age';

  @override
  String get profileStatWeight => 'Weight';

  @override
  String get profileStatHeight => 'Height';

  @override
  String get profileStatBmi => 'BMI';

  @override
  String get profileTourUpdateMeasuresTitle => 'Update Your Measurements';

  @override
  String get profileTourUpdateMeasuresDesc =>
      'Tap here to log new weigh-ins, adjust your height, or update your activity level.';

  @override
  String get profileBodyCompHeader => 'BODY COMPOSITION & BIOMETRICS';

  @override
  String get profileBodyCompSubtitle =>
      'Anthropometric metrics and metabolic estimates';

  @override
  String get profileTourBodyCompTitle => 'Body Composition';

  @override
  String get profileTourBodyCompDesc =>
      'Check your weight, height with metric equivalents, body fat %, and WHO-classified BMI.';

  @override
  String get profileBaseMetricsHeader => 'BASE METRICS';

  @override
  String profileEquivalentTo(String value) {
    return 'Equals $value';
  }

  @override
  String get profileBodyFatPercentLabel => 'BODY FAT %';

  @override
  String get profileTourMetabolismTitle => 'Metabolism & Daily Burn';

  @override
  String get profileTourMetabolismDesc =>
      'See your lean vs. fat mass in kg, resting calories burned (BMR), and total daily energy expenditure (TDEE).';

  @override
  String get profileMassDistributionHeader => 'ESTIMATED MASS DISTRIBUTION';

  @override
  String profileFatFreeSubtitle(String percent) {
    return '$percent fat-free';
  }

  @override
  String profileBodyFatSubtitle(String percent) {
    return '$percent body fat';
  }

  @override
  String get profileMetabolismHeader => 'METABOLISM & ENERGY EXPENDITURE';

  @override
  String get profileBmrSubtitle => 'Resting calorie burn';

  @override
  String get profileTdeeSubtitle => 'Maintenance with activity';

  @override
  String get profileHealthyWeightHeader => 'ESTIMATED HEALTHY WEIGHT (WHO)';

  @override
  String get profileHealthyWeightDesc =>
      'Recommended range based on normal BMI (18.5 - 24.9) for your height.';

  @override
  String get profileHabitsHealthHeader => 'HABITS & HEALTH BACKGROUND';

  @override
  String get profileHabitsHealthSubtitle => 'Clinical info to train safely';

  @override
  String get profileRegisteredMedicalCondition =>
      'Registered Medical Condition:';

  @override
  String get profileGeneralNotesLabel => 'General Notes:';

  @override
  String get profileNoRestrictiveConditions =>
      'No restrictive medical conditions or allergies recorded.';

  @override
  String get profileUpdateDataTitle => 'Update Data & Biometrics';

  @override
  String get profileUpdateDataSubtitle =>
      'BMI and metabolic metrics will be recalculated upon saving.';

  @override
  String get profileHeightFieldLabel => 'Height (cm or m - e.g., 175 or 1.75)';

  @override
  String get profileBodyFatFieldLabel => 'Body fat %';

  @override
  String get profileActivityFieldLabel =>
      'Activity level (sedentary, light, moderate, active, very_active)';

  @override
  String get profileMedicalConditionsFieldLabel => 'Medical conditions';

  @override
  String get profileAllergiesFieldLabel => 'Allergies';

  @override
  String get profileExperienceFieldLabel => 'Experience';

  @override
  String get profileNotesFieldLabel => 'Notes';

  @override
  String get profileChangesSavedSuccess => 'Changes saved successfully';

  @override
  String get profileSaveError => 'Error saving data';

  @override
  String profileSaveErrorDetail(String detail) {
    return 'Error saving data: $detail';
  }

  @override
  String get profileCoachKpiStudents => 'Students';

  @override
  String get profileCoachKpiRoutines => 'Routines';

  @override
  String get profileCoachKpiRating => 'Rating';

  @override
  String get profileCoachKpiExp => 'Exp.';

  @override
  String profileYearsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yrs',
      one: '1 yr',
    );
    return '$_temp0';
  }

  @override
  String get profilePhotoSheetTitle => 'Profile Photo';

  @override
  String get profileChooseGallery => 'Choose from gallery';

  @override
  String get profileTakePhoto => 'Take photo with camera';

  @override
  String get profileDeleteCurrentPhoto => 'Delete current photo';

  @override
  String get profileSavingPhotoCloud => 'Saving photo to the cloud...';

  @override
  String get profilePhotoUpdatedSuccess =>
      'Profile photo updated successfully!';

  @override
  String get profilePhotoUploadError =>
      'Could not upload profile photo. Please try again.';

  @override
  String get profilePhotoDeleted => 'Profile photo deleted';

  @override
  String get profilePhotoDeleteError => 'Error deleting profile photo';

  @override
  String get profileBannerSheetTitle => 'Cover / Banner Image';

  @override
  String get profileSavingBannerCloud => 'Saving banner to the cloud...';

  @override
  String get profileBannerUpdatedSuccess => 'Banner updated successfully!';

  @override
  String profileBannerUploadError(String error) {
    return 'Error uploading banner: $error';
  }

  @override
  String get profileRemovingBanner => 'Removing banner...';

  @override
  String get profileBannerRemovedSuccess => 'Banner removed successfully';

  @override
  String get profileBannerRemoveError => 'Error removing banner';

  @override
  String get exerciseTagVariant => 'Variant';

  @override
  String get exerciseTagBase => 'Base';
}
