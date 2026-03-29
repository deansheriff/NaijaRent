/// API configuration constants
class ApiConstants {
  ApiConstants._();

  // Base URL — will be overridden per flavor
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:3000/api',
  );

  // Auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/verify-otp';
  static const String resendOtp = '/auth/resend-otp';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String refreshToken = '/auth/refresh-token';
  static const String googleAuth = '/auth/google';
  static const String logout = '/auth/logout';

  // Users
  static const String userProfile = '/users/me';
  static const String uploadPhoto = '/users/upload-photo';
  static const String uploadDocument = '/users/upload-document';

  // Listings
  static const String listings = '/listings';
  static String listingById(String id) => '/listings/$id';
  static const String featuredListings = '/listings/featured';
  static String listingImages(String id) => '/listings/$id/images';
  static String listingAnalytics(String id) => '/listings/$id/analytics';
  static String duplicateListing(String id) => '/listings/$id/duplicate';

  // Wishlist
  static const String wishlist = '/wishlist';
  static String removeWishlist(String id) => '/wishlist/$id';

  // Inquiries
  static const String inquiries = '/inquiries';
  static String inquiryById(String id) => '/inquiries/$id';

  // Inspections
  static const String inspections = '/inspections';
  static String inspectionById(String id) => '/inspections/$id';

  // Chat
  static const String conversations = '/conversations';
  static String messages(String conversationId) =>
      '/conversations/$conversationId/messages';

  // Payments
  static const String initializePayment = '/payments/initialize';
  static const String verifyPayment = '/payments/verify';
  static const String paymentHistory = '/payments/history';

  // Subscriptions
  static const String subscriptions = '/subscriptions';

  // Admin
  static const String adminUsers = '/admin/users';
  static const String adminListings = '/admin/listings';
  static const String adminVerificationQueue = '/admin/verification-queue';
  static const String adminPayments = '/admin/payments';
  static const String adminAnalytics = '/admin/analytics';
  static const String adminBroadcast = '/admin/broadcast';

  // Geocoding (Nominatim — free, no API key)
  static const String nominatimSearch =
      'https://nominatim.openstreetmap.org/search';
  static const String nominatimReverse =
      'https://nominatim.openstreetmap.org/reverse';
}
