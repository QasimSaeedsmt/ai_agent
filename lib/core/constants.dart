import 'package:flutter/material.dart';

class AppConstants {
  static const String awsRegion = 'us-west-2';
  static const String s3Bucket = 'ai-agent-app-bucket';
  static const String apiGatewayUrl = 'https://api.myagent.ai';
  static const String cognitoUserPoolId = 'us-west-2_example';
  static const String cognitoClientId = 'exampleclientid123';
  static const String wakeWord = 'hey agent';

  static const String routeLogin = '/login';
  static const String routeSignup = '/signup';
  static const String routeHome = '/home';
  static const String routeDashboard = '/dashboard';
  static const String routeLeadCapture = '/lead_capture';
  static const String routeLeadList = '/lead_list';
  static const String routeLeadDetail = '/lead_detail';
  static const String routeMessaging = '/messaging';
  static const String routeMessageDetail = '/message_detail';
  static const String routeContacts = '/contacts';
  static const String routeMessageTemplates = '/message_templates';
  static const String routeCall = '/call';
  static const String routeCallHistory = '/call_history';
  static const String routeCallSettings = '/call_settings';
  static const String routeVoiceCommand = '/voice_command';
  static const String routeVoiceClone = '/voice_clone';
  static const String routeAIConversation = '/ai_conversation';
  static const String routeProfile = '/profile';

  static const String roleAdmin = 'admin';
  static const String roleAgent = 'agent';
  static const String roleClient = 'client';

  static const Color primaryColor = Color(0xFF005AEE);
  static const Color dangerColor = Color(0xFFE53935);
  static const Color successColor = Color(0xFF43A047);
}
