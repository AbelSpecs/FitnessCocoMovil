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
}
