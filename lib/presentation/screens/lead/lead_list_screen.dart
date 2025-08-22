// lib/presentation/screens/lead_list_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/entities/lead_entities.dart';
import '../../widgets/lead_list_item.dart';


class LeadListScreen extends StatefulWidget {
  const LeadListScreen({super.key});

  @override
  State<LeadListScreen> createState() => _LeadListScreenState();
}

class _LeadListScreenState extends State<LeadListScreen> {
  bool _isLoading = true;
  String? _errorMessage;
  List<LeadEntity> _leads = [];

  @override
  void initState() {
    super.initState();
    _fetchLeads();
  }

  Future<void> _fetchLeads() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Mock delay & data
      await Future.delayed(const Duration(seconds: 2));

      // Mock leads data
      _leads = List.generate(
        10,
            (index) => LeadEntity(
          id: 'lead_$index',
          name: 'Lead Name $index',
          email: 'lead$index@example.com',
          phone: '+1234567890$index',
          notes: 'Some notes for lead $index',
          createdAt: DateTime.now().subtract(Duration(days: index)),
        ),
      );

      // Uncomment when repository ready
      /*
      _leads = await LeadRepository.getLeads();
      */

    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _onLeadTap(LeadEntity lead) {
    context.push('/lead_detail/${lead.id}');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Leads')),
      body: RefreshIndicator(
        onRefresh: _fetchLeads,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _errorMessage != null
            ? Center(
          child: Text(
            _errorMessage!,
            style: TextStyle(color: theme.colorScheme.error),
          ),
        )
            : _leads.isEmpty
            ? Center(
          child: Text(
            'No leads found.',
            style: theme.textTheme.bodyLarge,
          ),
        )
            : ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _leads.length,
          separatorBuilder: (_, __) => const Divider(height: 16),
          itemBuilder: (context, index) {
            final lead = _leads[index];
            return LeadListItemWidget(
              lead: lead,
              onTap: () => _onLeadTap(lead),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/lead_capture');
        },
        child: const Icon(Icons.add),
        tooltip: 'Add Lead',
      ),
    );
  }
}
