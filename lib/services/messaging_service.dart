// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
//
// class MessagingService {
//   static const String _baseUrl = 'https://yourapi.example.com/api';
//
//   // Fetch all contacts
//   static Future<ServiceResponse<List<Contact>>> fetchContacts() async {
//     try {
//       final response = await http.get(Uri.parse('$_baseUrl/contacts'));
//       if (response.statusCode == 200) {
//         final List<dynamic> jsonData = json.decode(response.body);
//         final contacts = jsonData.map((e) => Contact.fromJson(e)).toList();
//         return ServiceResponse(success: true, data: contacts);
//       }
//       return ServiceResponse(success: false, message: 'Failed to load contacts');
//     } catch (e) {
//       return ServiceResponse(success: false, message: e.toString());
//     }
//   }
//
//   // Fetch conversations overview (for MessagingScreen)
//   static Future<ServiceResponse<List<Conversation>>> fetchConversations() async {
//     try {
//       final response = await http.get(Uri.parse('$_baseUrl/conversations'));
//       if (response.statusCode == 200) {
//         final List<dynamic> jsonData = json.decode(response.body);
//         final conversations = jsonData.map((e) => Conversation.fromJson(e)).toList();
//         return ServiceResponse(success: true, data: conversations);
//       }
//       return ServiceResponse(success: false, message: 'Failed to load conversations');
//     } catch (e) {
//       return ServiceResponse(success: false, message: e.toString());
//     }
//   }
//
//   // Fetch messages by conversation or contact ID
//   static Future<ServiceResponse<List<Message>>> fetchMessages(String conversationId) async {
//     try {
//       final response = await http.get(Uri.parse('$_baseUrl/conversations/$conversationId/messages'));
//       if (response.statusCode == 200) {
//         final List<dynamic> jsonData = json.decode(response.body);
//         final messages = jsonData.map((e) => Message.fromJson(e)).toList();
//         return ServiceResponse(success: true, data: messages);
//       }
//       return ServiceResponse(success: false, message: 'Failed to load messages');
//     } catch (e) {
//       return ServiceResponse(success: false, message: e.toString());
//     }
//   }
//
//   // Send a message to a conversation
//   static Future<ServiceResponse<Message>> sendMessage({
//     required String conversationId,
//     required String senderId,
//     required String text,
//   }) async {
//     try {
//       final response = await http.post(
//         Uri.parse('$_baseUrl/conversations/$conversationId/messages'),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode({
//           'senderId': senderId,
//           'text': text,
//         }),
//       );
//       if (response.statusCode == 201) {
//         final data = json.decode(response.body);
//         final message = Message.fromJson(data);
//         return ServiceResponse(success: true, data: message);
//       }
//       return ServiceResponse(success: false, message: 'Failed to send message');
//     } catch (e) {
//       return ServiceResponse(success: false, message: e.toString());
//     }
//   }
//
//   // Fetch message templates
//   static Future<ServiceResponse<List<MessageTemplate>>> fetchMessageTemplates() async {
//     try {
//       final response = await http.get(Uri.parse('$_baseUrl/message_templates'));
//       if (response.statusCode == 200) {
//         final List<dynamic> jsonData = json.decode(response.body);
//         final templates = jsonData.map((e) => MessageTemplate.fromJson(e)).toList();
//         return ServiceResponse(success: true, data: templates);
//       }
//       return ServiceResponse(success: false, message: 'Failed to load templates');
//     } catch (e) {
//       return ServiceResponse(success: false, message: e.toString());
//     }
//   }
//
// // You can add update/delete templates, contacts, etc. similarly
// }
