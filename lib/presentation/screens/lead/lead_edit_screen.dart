import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/lead_form_widget.dart';


class LeadEditScreen extends StatefulWidget {
  final String leadId;

  const LeadEditScreen({super.key, required this.leadId});

  @override
  State<LeadEditScreen> createState() => _LeadEditScreenState();
}

class _LeadEditScreenState extends State<LeadEditScreen> {
  bool _isLoading = true;
  bool _isSubmitting = false;
  String? _errorMessage;

  // Mock lead data - replace with real data fetch:
  String? _name;
  String? _email;
  String? _phone;
  String? _notes;

  @override
  void initState() {
    super.initState();
    _loadLeadData();
  }

  Future<void> _loadLeadData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Mock delay to simulate fetching data from API:
      await Future.delayed(const Duration(seconds: 2));

      // Mock data - replace with real fetch:
      /*
      final lead = await LeadRepository.getLeadById(widget.leadId);
      _name = lead.name;
      _email = lead.email;
      _phone = lead.phone;
      _notes = lead.notes;
      */

      _name = 'Jane Doe';
      _email = 'jane.doe@example.com';
      _phone = '+1234567890';
      _notes = 'Interested in product X';

      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  Future<void> _handleSubmit({
    required String name,
    required String? email,
    required String? phone,
    required String? notes,
  }) async {
    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      // Mock delay to simulate API update call:
      await Future.delayed(const Duration(seconds: 2));

      // Replace with real update logic:
      /*
      final response = await LeadRepository.updateLead(
        leadId: widget.leadId,
        name: name,
        email: email,
        phone: phone,
        notes: notes,
      );
      if (!response.success) {
        throw Exception(response.message);
      }
      */

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lead updated successfully!')),
      );

      context.pop(); // Go back after successful update
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Lead')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.redAccent),
                  textAlign: TextAlign.center,
                ),
              ),
            Expanded(
              child: LeadFormWidget(
                initialName: _name,
                initialEmail: _email,
                initialPhone: _phone,
                initialNotes: _notes,
                isSubmitting: _isSubmitting,
                onSubmit: _handleSubmit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
