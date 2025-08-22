// lib/presentation/screens/lead_capture_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/lead_form_widget.dart';


class LeadCaptureScreen extends StatefulWidget {
  const LeadCaptureScreen({super.key});

  @override
  State<LeadCaptureScreen> createState() => _LeadCaptureScreenState();
}

class _LeadCaptureScreenState extends State<LeadCaptureScreen> {
  bool _isSubmitting = false;
  String? _errorMessage;

  Future<void> _handleSubmit(Map<String, String> data) async {
    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      // Mock API delay
      await Future.delayed(const Duration(seconds: 2));

      // Uncomment and implement real API call here
      /*
      final response = await LeadRepository.createLead(
        name: data['name']!,
        email: data['email'] ?? '',
        phone: data['phone'] ?? '',
        address: data['address'] ?? '',
        notes: data['notes'] ?? '',
      );
      if (!response.success) {
        throw Exception(response.message);
      }
      */

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lead captured successfully!')),
      );

      context.pop();
    } catch (e) {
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
    return Scaffold(
      appBar: AppBar(title: const Text('Capture Lead')),
      body: Stack(
        children: [
          LeadFormWidget(
            onSubmit: ({required email, required name, required notes, required phone}) {

            },
            // onSubmit: _handleSubmit,
            isSubmitting: false,
          ),
          if (_isSubmitting)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
          if (_errorMessage != null)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(8),
                color: Colors.red.shade700,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
