
import 'api_service.dart';

class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;

  ApiResponse({required this.success, required this.message, this.data});
}

class LeadService {
  /// Create a new lead
  static Future<ApiResponse<Map<String, dynamic>>> createLead({
    required String name,
    String? email,
    String? phone,
    String? address,
    String? notes,
  }) async {
    try {
      final Map<String, dynamic> leadData = {
        'name': name,
        'email': email ?? '',
        'phone': phone ?? '',
        'address': address ?? '',
        'notes': notes ?? '',
      };

      final response = await ApiService.post('leads', leadData);

      return ApiResponse(
        success: response['success'] ?? true,
        message: response['message'] ?? 'Lead created successfully',
        data: response['data'],
      );
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  /// Fetch all leads (List)
  static Future<ApiResponse<List<Map<String, dynamic>>>> fetchLeads() async {
    try {
      final response = await ApiService.get('leads');

      return ApiResponse(
        success: response['success'] ?? true,
        message: response['message'] ?? 'Leads fetched successfully',
        data: List<Map<String, dynamic>>.from(response['data'] ?? []),
      );
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  /// Fetch single lead by ID
  static Future<ApiResponse<Map<String, dynamic>>> fetchLeadById(String id) async {
    try {
      final response = await ApiService.get('leads/$id');

      return ApiResponse(
        success: response['success'] ?? true,
        message: response['message'] ?? 'Lead fetched successfully',
        data: Map<String, dynamic>.from(response['data'] ?? {}),
      );
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  /// Update existing lead by ID
  static Future<ApiResponse<Map<String, dynamic>>> updateLead({
    required String id,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? notes,
  }) async {
    try {
      final Map<String, dynamic> updateData = {};
      if (name != null) updateData['name'] = name;
      if (email != null) updateData['email'] = email;
      if (phone != null) updateData['phone'] = phone;
      if (address != null) updateData['address'] = address;
      if (notes != null) updateData['notes'] = notes;

      final response = await ApiService.put('leads/$id', updateData);

      return ApiResponse(
        success: response['success'] ?? true,
        message: response['message'] ?? 'Lead updated successfully',
        data: response['data'],
      );
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  /// Delete lead by ID
  static Future<ApiResponse<void>> deleteLead(String id) async {
    try {
      final response = await ApiService.delete('leads/$id');

      return ApiResponse(
        success: response['success'] ?? true,
        message: response['message'] ?? 'Lead deleted successfully',
      );
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }
}
