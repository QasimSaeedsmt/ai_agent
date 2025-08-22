// lib/domain/entities/lead_entity.dart

class LeadEntity {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String notes;
  final DateTime createdAt;

  LeadEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.notes,
    required this.createdAt,
  });
}
