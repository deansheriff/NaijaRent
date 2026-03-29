/// App-wide string constants
class AppStrings {
  AppStrings._();

  static const String appName = 'NaijaRent';
  static const String tagline = 'Find your perfect home in Nigeria';

  // Onboarding
  static const String onboarding1Title = 'Discover Your Dream Home';
  static const String onboarding1Desc =
      'Browse thousands of verified apartments across all 36 states and the FCT.';
  static const String onboarding2Title = 'Connect With Landlords';
  static const String onboarding2Desc =
      'Chat directly with property owners, schedule inspections, and negotiate with confidence.';
  static const String onboarding3Title = 'Pay Securely With Paystack';
  static const String onboarding3Desc =
      'Make rental payments safely using card, bank transfer, or USSD — all in Naira.';

  // Auth
  static const String login = 'Log In';
  static const String signup = 'Sign Up';
  static const String getStarted = 'Get Started';
  static const String continueWithGoogle = 'Continue with Google';
  static const String forgotPassword = 'Forgot Password?';
  static const String createAccount = 'Create Account';
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String verifyEmail = 'Verify Your Email';
  static const String enterOtp = 'Enter the 6-digit code sent to';
  static const String resendCode = 'Resend Code';

  // Roles
  static const String iAmTenant = "I'm looking for a place";
  static const String iAmLandlord = "I'm listing a property";

  // Tenant
  static const String searchPlaceholder = 'Search by location, city, or state...';
  static const String featuredListings = 'Featured Listings';
  static const String nearYou = 'Near You';
  static const String recentlyAdded = 'Recently Added';
  static const String savedProperties = 'Saved Properties';
  static const String requestInspection = 'Request Inspection';
  static const String saveToWishlist = 'Save to Wishlist';
  static const String shareOnWhatsApp = 'Share on WhatsApp';
  static const String viewOnGoogleMaps = 'View on Google Maps';

  // Landlord
  static const String myListings = 'My Listings';
  static const String addListing = 'Add New Listing';
  static const String editListing = 'Edit Listing';
  static const String listingAnalytics = 'Analytics';

  // Currency
  static const String nairaSymbol = '₦';

  // Errors
  static const String networkError =
      'No internet connection. Please check your network.';
  static const String genericError = 'Something went wrong. Please try again.';
  static const String sessionExpired =
      'Your session has expired. Please log in again.';
}
