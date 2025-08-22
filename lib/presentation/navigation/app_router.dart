import 'package:ai_agent/presentation/notification/notification_screen.dart';
import 'package:ai_agent/presentation/screens/messagingScreens/messaging_menu_screen.dart';
import 'package:ai_agent/presentation/screens/voice/voice_menu_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../home/home_screen.dart';
import '../screens/auth/admin_dashboard.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/reset_password_screen.dart';
import '../screens/call/call_navigation_screen.dart';
import '../screens/lead/lead_edit_screen.dart';
import '../screens/lead/leads_navigation_screen.dart';
import '../screens/messagingScreens/contacts_screen.dart';
import '../screens/messagingScreens/message_details_screen.dart';
import '../screens/messagingScreens/messaging_screen.dart';
import '../screens/messagingScreens/messaging_template_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/auth/profile_screen.dart';
import '../screens/lead/lead_capture_screen.dart';
import '../screens/lead/lead_list_screen.dart';
import '../screens/lead/lead_detail_screen.dart';
import '../screens/call/call_screen.dart';
import '../screens/call/call_history_screen.dart';
import '../screens/call/call_settings_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/voice/voice_command_screen.dart';
import '../screens/voice/voice_clone_screen.dart';
import '../screens/ai/ai_conversation_screen.dart';
import 'app_route_observer.dart';


class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/admin_dashboard', builder: (_, __) => const AdminDashboardScreen()), // Your admin screen

      GoRoute(path: '/', builder: (context, state) => const OnboardingScreen()),
      GoRoute(path: '/notifications',builder:(context,state)=>const NotificationScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (context, state) => const SignupScreen()),
      GoRoute(path: '/reset_password', builder: (context, state) => const ResetPasswordScreen()),  // <- Added route
      GoRoute(path: '/profile', builder: (context, state) => const ProfileScreen()),
  GoRoute(
  path: '/home',
  builder: (context, state) {
  final extra = state.extra as Map<String, dynamic>?;
  final email = extra?['email'] as String? ?? '';
  return HomeScreen(userEmail: email);
  },
  ),
  GoRoute(path: '/lead_edit', builder: (context, state) => const LeadEditScreen(leadId: '',)),
      GoRoute(path: '/lead_list', builder: (context, state) => const LeadListScreen()),

  // GoRoute(path: '/dashboard', builder: (context, state) => const DashboardScreen()),
      GoRoute(path: '/lead_capture', builder: (context, state) => const LeadCaptureScreen()),
      GoRoute(path: '/lead_menu', builder: (context, state) => const LeadsMenuScreen()),
      GoRoute(path: '/lead_detail', builder: (context, state) => const LeadDetailScreen(leadId: '',)),
      GoRoute(path: '/messaging', builder: (context, state) => const MessagingMenuScreen()),
      GoRoute(path: '/message_detail', builder: (context, state) => const MessageDetailScreen(
        contactName: '',contactId: "",)),
      GoRoute(path: '/contacts', builder: (context, state) => const ContactsScreen()),
      GoRoute(path: '/message_templates', builder: (context, state) => const MessageTemplatesScreen()),
      GoRoute(path: '/call', builder: (context, state) => const CallMenuScreen()),
      GoRoute(path: '/call_screen', builder: (context, state) => const CallScreen()),

      GoRoute(path: '/call_history', builder: (context, state) => const CallHistoryScreen()),
      GoRoute(path: '/call_settings', builder: (context, state) => const CallSettingsScreen()),
      GoRoute(path: '/voice_menu', builder: (context, state) => const VoiceMenuScreen()),

      GoRoute(path: '/voice_command', builder: (context, state) => const VoiceCommandScreen()),
      GoRoute(path: '/voice_clone', builder: (context, state) => const VoiceCloneScreen()),
      GoRoute(path: '/ai_conversation', builder: (context, state) => const AIConversationScreen()),
    ],
    observers: [AppRouteObserver()],
  );
}
