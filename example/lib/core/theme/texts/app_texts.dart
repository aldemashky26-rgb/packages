/// Centralized copy for the auth presentation layer.
/// Keeps widgets declarative by moving raw strings out of the UI code.
final class AppTexts {
  const AppTexts._();

  // Onboarding
  static const String onboardingTitle = 'Best Beverage at our Town';
  static const String onboardingDescription =
      'Order your favorite drinks easily with our app! Enjoy rewards and exclusive offers right at your fingertips.';

  // Onboarding 3 - Role Selection
  static const String chooseYourRole = 'choose your role';
  static const String chooseBrowseOrSignIn = 'Sip In, Sip Back';
  static const String browseOrSignInQuestion =
      'Join us as a new guest or a returning friend — our menu brews happiness.';
  static const String roleQuestion =
      'are you here as a guest or part of our staff team?';

  // Guest Role
  static const String guest = 'Guest';
  static const String continueAsGuest = 'continue as guest';
  static const String staff = 'Staff';
  static const String loginToYourAccount = 'login to your account';

  // Staff Role
  static const String imStaffMember = 'i\'m staff member';
  static const String accessStaffFeatures = 'access staff features';
  static const String browseAsGuest = 'browse as guest';

  // Sign In Page
  static const String welcomeTitle = 'welcome to blckout';
  static const String welcomeSubtitle = 'app enter your info to get started';
  static const String emailLabel = 'email';
  static const String emailHint = 'enter your email';
  static const String phoneLabel = 'phone';
  static const String phoneHint = 'enter your phone';
  static const String passwordLabel = 'password';
  static const String passwordHint = 'enter your password';
  static const String fillAllFields = 'please fill in all fields';
  static const String logIn = 'log in';
  static const String sendOTP = 'send otp';
  static const String otpLabel = 'otp code';
  static const String otpHint = 'enter otp code';
  static const String verifyOTP = 'verify otp';
  static const String otpSentMessage = 'otp sent to your phone';
  static const String dontHaveAccount = 'don\'t have an account?';
  static const String signUp = 'sign up';
  static const String arabicLogo = 'بلاك أوت';

  // Sign Up Page
  static const String createAccountTitle = 'create your account';
  static const String createAccountSubtitle = 'join us to get started';
  static const String nameLabel = 'full name';
  static const String nameHint = 'enter your full name';
  static const String firstNameLabel = 'first name';
  static const String firstNameHint = 'enter your first name';
  static const String lastNameLabel = 'last name';
  static const String lastNameHint = 'enter your last name';
  static const String emailOrPhoneLabel = 'email or phone';
  static const String emailOrPhoneHint = 'enter your email or phone';
  static const String confirmPasswordLabel = 'confirm password';
  static const String confirmPasswordHint = 're-enter your password';
  static const String termsAndConditions = 'i agree to the terms & conditions';
  static const String createAccount = 'create account';
  static const String alreadyHaveAccount = 'already have an account?';
  static const String signIn = 'sign in';
  static const String passwordTooShort =
      'password must be at least 8 characters';
  static const String passwordNoUppercase =
      'password must contain uppercase letter';
  static const String passwordNoLowercase =
      'password must contain lowercase letter';
  static const String passwordNoNumber = 'password must contain a number';
  static const String passwordsDoNotMatch = 'passwords do not match';
  static const String acceptTermsError = 'please accept terms & conditions';
  static const String emailOrPhoneAlreadyUsed = 'email/phone already in use';
  static const String offlineError = 'no internet connection';
}
