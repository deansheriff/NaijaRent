import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ── Auth Screens ─────────────────────────────────────────
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/auth/presentation/screens/onboarding_screen.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/signup_screen.dart';
import '../features/auth/presentation/screens/otp_verification_screen.dart';
import '../features/auth/presentation/screens/forgot_password_screen.dart';

// ── Tenant Screens ───────────────────────────────────────
import '../features/tenant/home/presentation/screens/tenant_home_screen.dart';
import '../features/tenant/search/presentation/screens/search_screen.dart';
import '../features/tenant/property_detail/presentation/screens/property_detail_screen.dart';
import '../features/tenant/wishlist/presentation/screens/wishlist_screen.dart';
import '../features/tenant/chat/presentation/screens/chat_list_screen.dart';
import '../features/tenant/profile/presentation/screens/tenant_profile_screen.dart';
import '../features/tenant/notifications/presentation/screens/notifications_screen.dart';

// ── Landlord Screens ─────────────────────────────────────
import '../features/landlord/dashboard/presentation/screens/landlord_dashboard_screen.dart';
import '../features/landlord/listings/presentation/screens/my_listings_screen.dart';
import '../features/landlord/listings/presentation/screens/create_listing_screen.dart';
import '../features/landlord/inquiries/presentation/screens/inquiries_screen.dart';
import '../features/landlord/profile/presentation/screens/landlord_profile_screen.dart';

// ── Admin Screens ────────────────────────────────────────
import '../features/admin/dashboard/presentation/screens/admin_dashboard_screen.dart';

// ── Shell (bottom nav) ──────────────────────────────────
import '../core/widgets/tenant_shell.dart';
import '../core/widgets/landlord_shell.dart';

/// Route path constants
class RoutePaths {
  RoutePaths._();

  // Auth
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const signup = '/signup';
  static const otpVerification = '/otp-verification';
  static const forgotPassword = '/forgot-password';

  // Tenant
  static const tenantHome = '/tenant';
  static const tenantSearch = '/tenant/search';
  static const tenantWishlist = '/tenant/wishlist';
  static const tenantChat = '/tenant/chat';
  static const tenantProfile = '/tenant/profile';
  static const tenantNotifications = '/tenant/notifications';
  static const propertyDetail = '/property/:id';

  // Landlord
  static const landlordDashboard = '/landlord';
  static const landlordListings = '/landlord/listings';
  static const landlordCreateListing = '/landlord/listings/create';
  static const landlordInquiries = '/landlord/inquiries';
  static const landlordProfile = '/landlord/profile';

  // Admin
  static const adminDashboard = '/admin';
}

/// Route name constants
class RouteNames {
  RouteNames._();

  static const splash = 'splash';
  static const onboarding = 'onboarding';
  static const login = 'login';
  static const signup = 'signup';
  static const otpVerification = 'otp-verification';
  static const forgotPassword = 'forgot-password';

  static const tenantHome = 'tenant-home';
  static const tenantSearch = 'tenant-search';
  static const tenantWishlist = 'tenant-wishlist';
  static const tenantChat = 'tenant-chat';
  static const tenantProfile = 'tenant-profile';
  static const tenantNotifications = 'tenant-notifications';
  static const propertyDetail = 'property-detail';

  static const landlordDashboard = 'landlord-dashboard';
  static const landlordListings = 'landlord-listings';
  static const landlordCreateListing = 'landlord-create-listing';
  static const landlordInquiries = 'landlord-inquiries';
  static const landlordProfile = 'landlord-profile';

  static const adminDashboard = 'admin-dashboard';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RoutePaths.splash,
    debugLogDiagnostics: true,
    routes: [
      // ── Auth Routes ────────────────────────────────────
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.onboarding,
        name: RouteNames.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RoutePaths.login,
        name: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.signup,
        name: RouteNames.signup,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: RoutePaths.otpVerification,
        name: RouteNames.otpVerification,
        builder: (context, state) {
          final email = state.uri.queryParameters['email'] ?? '';
          return OtpVerificationScreen(email: email);
        },
      ),
      GoRoute(
        path: RoutePaths.forgotPassword,
        name: RouteNames.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // ── Tenant Shell (Bottom Nav) ──────────────────────
      ShellRoute(
        builder: (context, state, child) => TenantShell(child: child),
        routes: [
          GoRoute(
            path: RoutePaths.tenantHome,
            name: RouteNames.tenantHome,
            builder: (context, state) => const TenantHomeScreen(),
          ),
          GoRoute(
            path: RoutePaths.tenantSearch,
            name: RouteNames.tenantSearch,
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: RoutePaths.tenantWishlist,
            name: RouteNames.tenantWishlist,
            builder: (context, state) => const WishlistScreen(),
          ),
          GoRoute(
            path: RoutePaths.tenantChat,
            name: RouteNames.tenantChat,
            builder: (context, state) => const ChatListScreen(),
          ),
          GoRoute(
            path: RoutePaths.tenantProfile,
            name: RouteNames.tenantProfile,
            builder: (context, state) => const TenantProfileScreen(),
          ),
        ],
      ),

      // ── Tenant Detail Routes ───────────────────────────
      GoRoute(
        path: RoutePaths.propertyDetail,
        name: RouteNames.propertyDetail,
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PropertyDetailScreen(propertyId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.tenantNotifications,
        name: RouteNames.tenantNotifications,
        builder: (context, state) => const NotificationsScreen(),
      ),

      // ── Landlord Shell (Bottom Nav) ────────────────────
      ShellRoute(
        builder: (context, state, child) => LandlordShell(child: child),
        routes: [
          GoRoute(
            path: RoutePaths.landlordDashboard,
            name: RouteNames.landlordDashboard,
            builder: (context, state) => const LandlordDashboardScreen(),
          ),
          GoRoute(
            path: RoutePaths.landlordListings,
            name: RouteNames.landlordListings,
            builder: (context, state) => const MyListingsScreen(),
          ),
          GoRoute(
            path: RoutePaths.landlordInquiries,
            name: RouteNames.landlordInquiries,
            builder: (context, state) => const InquiriesScreen(),
          ),
          GoRoute(
            path: RoutePaths.landlordProfile,
            name: RouteNames.landlordProfile,
            builder: (context, state) => const LandlordProfileScreen(),
          ),
        ],
      ),

      // ── Landlord Detail Routes ─────────────────────────
      GoRoute(
        path: RoutePaths.landlordCreateListing,
        name: RouteNames.landlordCreateListing,
        builder: (context, state) => const CreateListingScreen(),
      ),

      // ── Admin Routes ───────────────────────────────────
      GoRoute(
        path: RoutePaths.adminDashboard,
        name: RouteNames.adminDashboard,
        builder: (context, state) => const AdminDashboardScreen(),
      ),
    ],
  );
});
