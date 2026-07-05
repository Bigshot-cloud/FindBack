import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/authentication/providers/auth_state_provider.dart';
import '../../features/authentication/screens/login_screen.dart';
import '../../features/authentication/screens/splash_screen.dart';
import '../../features/authentication/screens/welcome_screen.dart';
import '../../features/authentication/screens/register_screen.dart';
import '../../features/authentication/screens/forgot_password_screen.dart';
import '../../features/items/screens/categories.dart';
import '../../features/items/screens/item_details.dart';
import '../../features/items/screens/items_dashboard.dreport_lost_item.dart';
import '../../features/items/screens/nearby_items.dart';
import '../../features/items/screens/qr_generator.dart';
import '../../features/items/screens/report_found_item.dart';
import '../../features/items/screens/report_history.dart' as items_history;
import '../../features/items/screens/rewards.dart';
import '../../features/items/screens/saved_items.dart';
import '../../features/items/screens/search_items.dart';
import '../../features/messages/screens/chat_screen.dart';
import '../../features/messages/screens/conversations_screen.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/people/screens/ai_matches.dart';
import '../../features/people/screens/emergency_contacts.dart';
import '../../features/people/screens/nearby_people.dart';
import '../../features/people/screens/people_dashboard.dart';
import '../../features/people/screens/person_details.dart';
import '../../features/people/screens/report_found_person.dart';
import '../../features/people/screens/report_history.dart';
import '../../features/people/screens/report_missing_person.dart';
import '../../features/people/screens/saved_cases.dart';
import '../../features/people/screens/search_people.dart';
import '../../features/people/screens/submit_tip.dart';
import '../../features/profile/screens/edit_profile.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/verification.dart';
import '../../features/service_selection/screens/service_selection_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/help/screens/about_screen.dart';
import '../../features/help/screens/contact_support_screen.dart';
import '../../features/help/screens/faq_screen.dart';
import '../../features/help/screens/help_center_screen.dart';
import '../../features/help/screens/privacy_policy_screen.dart';
import '../../features/help/screens/terms_screen.dart';
import 'route_names.dart';

/// A notifier that translates the Auth State into a Listenable for GoRouter.
class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen(authStateProvider, (previous, next) {
      if (previous?.isLoading != next.isLoading || 
          previous?.value?.uid != next.value?.uid) {
        notifyListeners();
      }
    });

    // Also listen to the splash timer
    _ref.listen(isSplashFinishedProvider, (_, __) {
      notifyListeners();
    });
  }
}

final routerNotifierProvider = ChangeNotifierProvider((ref) => RouterNotifier(ref));

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(routerNotifierProvider);

  return GoRouter(
    initialLocation: RouteNames.splash,
    refreshListenable: notifier,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final authState = ref.read(authStateProvider);
      final isSplashFinished = ref.read(isSplashFinishedProvider);
      final location = state.uri.path;

      // Keep the user on Splash while Firebase is initializing OR until the timer finishes.
      if (authState.isLoading || !isSplashFinished) {
        return location == RouteNames.splash ? null : RouteNames.splash;
      }

      final user = authState.value;

      // Once loading finishes, immediately leave Splash.
      if (location == RouteNames.splash) {
        return user == null
            ? RouteNames.welcome
            : RouteNames.serviceSelection;
      }

      final isAuthRoute =
          location == RouteNames.login ||
          location == RouteNames.register ||
          location == RouteNames.welcome ||
          location == RouteNames.forgotPassword;

      // User is not logged in
      if (user == null) {
        return isAuthRoute ? null : RouteNames.welcome;
      }

      // User is logged in
      if (isAuthRoute) {
        return RouteNames.serviceSelection;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: RouteNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: RouteNames.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: RouteNames.serviceSelection,
        builder: (context, state) => const ServiceSelectionScreen(),
      ),
      GoRoute(
        path: RouteNames.peopleDashboard,
        builder: (context, state) => const PeopleDashboard(),
      ),
      GoRoute(
        path: RouteNames.personDetails,
        builder: (context, state) => const PersonDetails(),
      ),
      GoRoute(
        path: RouteNames.searchPeople,
        builder: (context, state) => const SearchPeopleScreen(),
      ),
      GoRoute(
        path: RouteNames.nearbyPeople,
        builder: (context, state) => const NearbyPeopleScreen(),
      ),
      GoRoute(
        path: RouteNames.aiMatches,
        builder: (context, state) => const AiMatchesScreen(),
      ),
      GoRoute(
        path: RouteNames.savedCases,
        builder: (context, state) => const SavedCasesScreen(),
      ),
      GoRoute(
        path: RouteNames.peopleReportHistory,
        builder: (context, state) => const ReportHistoryScreen(),
      ),
      GoRoute(
        path: RouteNames.itemsDashboard,
        builder: (context, state) => const ItemsDashboard(),
      ),
      GoRoute(
        path: RouteNames.itemDetails,
        builder: (context, state) => const ItemDetails(),
      ),
      GoRoute(
        path: RouteNames.searchItems,
        builder: (context, state) => const SearchItemsScreen(),
      ),
      GoRoute(
        path: RouteNames.nearbyItems,
        builder: (context, state) => const NearbyItemsScreen(),
      ),
      GoRoute(
        path: RouteNames.itemCategories,
        builder: (context, state) => const CategoriesScreen(),
      ),
      GoRoute(
        path: RouteNames.itemRewards,
        builder: (context, state) => const RewardsScreen(),
      ),
      GoRoute(
        path: RouteNames.savedItems,
        builder: (context, state) => const SavedItemsScreen(),
      ),
      GoRoute(
        path: RouteNames.itemsReportHistory,
        builder: (context, state) => const items_history.ReportHistoryScreen(),
      ),
      GoRoute(
        path: RouteNames.qrGenerator,
        builder: (context, state) => const QrGeneratorScreen(),
      ),
      GoRoute(
        path: RouteNames.reportLostItem,
        builder: (context, state) => const ReportLostItem(),
      ),
      GoRoute(
        path: RouteNames.reportFoundItem,
        builder: (context, state) => const ReportFoundItem(),
      ),
      GoRoute(
        path: RouteNames.submitTip,
        builder: (context, state) => const SubmitTipScreen(),
      ),
      GoRoute(
        path: RouteNames.emergencyContacts,
        builder: (context, state) => const EmergencyContactsScreen(),
      ),
      GoRoute(
        path: RouteNames.reportMissingPerson,
        builder: (context, state) => const ReportMissingPerson(),
      ),
      GoRoute(
        path: RouteNames.reportFoundPerson,
        builder: (context, state) => const ReportFoundPerson(),
      ),
      GoRoute(
        path: RouteNames.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: RouteNames.editProfile,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: RouteNames.verification,
        builder: (context, state) => const VerificationScreen(),
      ),
      GoRoute(
        path: RouteNames.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: RouteNames.messages,
        builder: (context, state) => const ConversationsScreen(),
      ),
      GoRoute(
        path: RouteNames.chat,
        builder: (context, state) => const ChatScreen(),
      ),
      GoRoute(
        path: RouteNames.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: RouteNames.helpCenter,
        builder: (context, state) => const HelpCenterScreen(),
      ),
      GoRoute(
        path: RouteNames.faq,
        builder: (context, state) => const FaqScreen(),
      ),
      GoRoute(
        path: RouteNames.contactSupport,
        builder: (context, state) => const ContactSupportScreen(),
      ),
      GoRoute(
        path: RouteNames.about,
        builder: (context, state) => const AboutScreen(),
      ),
      GoRoute(
        path: RouteNames.privacyPolicy,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        path: RouteNames.terms,
        builder: (context, state) => const TermsScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('No route defined for ${state.uri.path}'),
      ),
    ),
  );
});
