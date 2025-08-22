// lib/presentation/screens/lead_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LeadDetailScreen extends StatefulWidget {
  final String leadId;
  const LeadDetailScreen({super.key, required this.leadId});

  @override
  State<LeadDetailScreen> createState() => _LeadDetailScreenState();
}

class _LeadDetailScreenState extends State<LeadDetailScreen> {
  bool _isLoading = true;
  String? _errorMessage;
  Lead? _lead;

  @override
  void initState() {
    super.initState();
    _fetchLeadDetail();
  }

  Future<void> _fetchLeadDetail() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await Future.delayed(const Duration(seconds: 2)); // simulate network delay

      // Mock lead detail - replace with real API call
      /*
      final response = await LeadRepository.getLeadById(widget.leadId);
      if (!response.success) {
        throw Exception(response.message);
      }
      _lead = response.data;
      */

      // Mock data
      _lead = Lead(
        id: widget.leadId,
        name: 'Alice Johnson',
        email: 'alice.johnson@example.com',
        phone: '+1234567890',
        address: '123 Main Street, City, Country',
        notes: 'Interested in product X. Follow up next week.',
      );

      if (mounted) setState(() => _isLoading = false);
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  void _goToEdit() {
    context.push('/lead_edit/${widget.leadId}');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lead Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _lead == null ? null : _goToEdit,
            tooltip: 'Edit Lead',
          )
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage != null
          ? Center(
        child: Text(
          _errorMessage!,
          style: TextStyle(color: theme.colorScheme.error),
          textAlign: TextAlign.center,
        ),
      )
          : _lead == null
          ? const Center(child: Text('Lead not found'))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(_lead!.name),
              subtitle: const Text('Name'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.email),
              title: Text(_lead!.email),
              subtitle: const Text('Email'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.phone),
              title: Text(_lead!.phone),
              subtitle: const Text('Phone'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.home),
              title: Text(_lead!.address ?? 'N/A'),
              subtitle: const Text('Address'),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.note),
              title: Text(_lead!.notes ?? 'No notes available'),
              subtitle: const Text('Notes'),
            ),
          ],
        ),
      ),
    );
  }
}

class Lead {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? address;
  final String? notes;

  Lead({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.address,
    this.notes,
  });
}
