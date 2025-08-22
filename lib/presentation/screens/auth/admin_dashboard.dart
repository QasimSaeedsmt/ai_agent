import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Mock data models
class Client {
  final String id;
  final String name;
  final String email;
  final DateTime joinDate;
  final String company;
  final String plan;
  final List<ServiceAssignment> services;

  Client({
    required this.id,
    required this.name,
    required this.email,
    required this.joinDate,
    required this.company,
    required this.plan,
    required this.services,
  });
}

class Service {
  final String id;
  final String name;
  final String description;
  final double basePrice;
  final String category;

  Service({
    required this.id,
    required this.name,
    required this.description,
    required this.basePrice,
    required this.category,
  });
}

class ServiceAssignment {
  final String serviceId;
  final DateTime assignedDate;
  DateTime? expirationDate;
  int usageLimit;
  int currentUsage;
  bool isActive;
  double customPrice;

  ServiceAssignment({
    required this.serviceId,
    required this.assignedDate,
    this.expirationDate,
    required this.usageLimit,
    this.currentUsage = 0,
    this.isActive = true,
    this.customPrice = 0,
  });
}

// Mock data
final List<Service> availableServices = [
  Service(
    id: 's1',
    name: 'Cloud Storage',
    description: 'Secure cloud storage service',
    basePrice: 9.99,
    category: 'Storage',
  ),
  Service(
    id: 's2',
    name: 'API Access',
    description: 'REST API access with rate limiting',
    basePrice: 19.99,
    category: 'Development',
  ),
  Service(
    id: 's3',
    name: 'Premium Support',
    description: '24/7 priority support',
    basePrice: 29.99,
    category: 'Support',
  ),
  Service(
    id: 's4',
    name: 'Data Analytics',
    description: 'Advanced analytics dashboard',
    basePrice: 39.99,
    category: 'Analytics',
  ),
  Service(
    id: 's5',
    name: 'User Management',
    description: 'Advanced user management tools',
    basePrice: 15.99,
    category: 'Management',
  ),
  Service(
    id: 's6',
    name: 'Backup Service',
    description: 'Automated data backup',
    basePrice: 12.99,
    category: 'Storage',
  ),
];

final List<Client> clients = [
  Client(
    id: 'c1',
    name: 'John Doe',
    email: 'john@example.com',
    joinDate: DateTime(2023, 1, 15),
    company: 'Tech Solutions Inc.',
    plan: 'Enterprise',
    services: [
      ServiceAssignment(
        serviceId: 's1',
        assignedDate: DateTime(2023, 2, 1),
        expirationDate: DateTime(2023, 12, 31),
        usageLimit: 100,
        currentUsage: 45,
        customPrice: 8.99,
      ),
      ServiceAssignment(
        serviceId: 's3',
        assignedDate: DateTime(2023, 3, 10),
        expirationDate: DateTime(2023, 9, 10),
        usageLimit: 50,
        currentUsage: 12,
      ),
    ],
  ),
  Client(
    id: 'c2',
    name: 'Jane Smith',
    email: 'jane@example.com',
    joinDate: DateTime(2023, 2, 20),
    company: 'DataWorks LLC',
    plan: 'Business',
    services: [
      ServiceAssignment(
        serviceId: 's2',
        assignedDate: DateTime(2023, 3, 5),
        expirationDate: DateTime(2024, 3, 5),
        usageLimit: 200,
        currentUsage: 87,
      ),
      ServiceAssignment(
        serviceId: 's4',
        assignedDate: DateTime(2023, 4, 15),
        expirationDate: DateTime(2023, 10, 15),
        usageLimit: 300,
        currentUsage: 89,
        customPrice: 35.99,
      ),
    ],
  ),
  Client(
    id: 'c3',
    name: 'Robert Johnson',
    email: 'robert@acme.com',
    joinDate: DateTime(2022, 11, 5),
    company: 'Acme Corp',
    plan: 'Enterprise',
    services: [
      ServiceAssignment(
        serviceId: 's1',
        assignedDate: DateTime(2022, 12, 1),
        expirationDate: DateTime(2023, 12, 1),
        usageLimit: 500,
        currentUsage: 423,
      ),
      ServiceAssignment(
        serviceId: 's2',
        assignedDate: DateTime(2023, 1, 10),
        expirationDate: null, // No expiration
        usageLimit: 1000,
        currentUsage: 756,
      ),
      ServiceAssignment(
        serviceId: 's4',
        assignedDate: DateTime(2023, 4, 15),
        expirationDate: DateTime(2023, 10, 15),
        usageLimit: 300,
        currentUsage: 89,
      ),
      ServiceAssignment(
        serviceId: 's6',
        assignedDate: DateTime(2023, 5, 20),
        expirationDate: DateTime(2023, 11, 20),
        usageLimit: 200,
        currentUsage: 45,
        customPrice: 10.99,
      ),
    ],
  ),
];

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  // Mock analytics data
  final Map<String, double> revenueByService = {
    'Cloud Storage': 1250.0,
    'API Access': 2840.0,
    'Premium Support': 1780.0,
    'Data Analytics': 3215.0,
    'User Management': 950.0,
    'Backup Service': 1120.0,
  };

  final Map<String, int> clientGrowth = {
    'Jan': 5,
    'Feb': 12,
    'Mar': 18,
    'Apr': 25,
    'May': 32,
    'Jun': 45,
  };

  // Calculate statistics
  int get totalClients => clients.length;

  int get activeServices {
    int count = 0;
    for (var client in clients) {
      count += client.services.where((s) => s.isActive).length;
    }
    return count;
  }

  int get pendingRequests => 3;

  int get expiringSoon {
    final now = DateTime.now();
    final thirtyDaysFromNow = now.add(const Duration(days: 30));
    int count = 0;

    for (var client in clients) {
      for (var service in client.services) {
        if (service.expirationDate != null &&
            service.expirationDate!.isAfter(now) &&
            service.expirationDate!.isBefore(thirtyDaysFromNow)) {
          count++;
        }
      }
    }
    return count;
  }

  double get totalRevenue {
    double total = 0;
    for (var client in clients) {
      for (var service in client.services) {
        final baseService = availableServices.firstWhere((s) => s.id == service.serviceId);
        total += service.customPrice > 0 ? service.customPrice : baseService.basePrice;
      }
    }
    return total;
  }

  void _navigate(BuildContext context, String route) {
    context.push(route);
  }

  // Mock function to assign a service
  void _assignService(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String selectedClient = clients.first.id;
        String selectedService = availableServices.first.id;
        int limit = 100;
        DateTime selectedDate = DateTime.now().add(const Duration(days: 30));

        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Assign New Service'),
              content: SizedBox(
                width: MediaQuery.of(context).size.width * 0.8,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: selectedClient,
                      items: clients.map((client) {
                        return DropdownMenuItem<String>(
                          value: client.id,
                          child: Text('${client.name} (${client.company})'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedClient = value!;
                        });
                      },
                      decoration: const InputDecoration(labelText: 'Select Client'),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: selectedService,
                      items: availableServices.map((service) {
                        return DropdownMenuItem<String>(
                          value: service.id,
                          child: Text(service.name),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedService = value!;
                        });
                      },
                      decoration: const InputDecoration(labelText: 'Select Service'),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      initialValue: limit.toString(),
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Usage Limit'),
                      onChanged: (value) {
                        limit = int.tryParse(value) ?? 100;
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text('Expiration Date: '),
                        TextButton(
                          onPressed: () async {
                            final DateTime? picked = await showDatePicker(
                              context: context,
                              initialDate: selectedDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (picked != null) {
                              setState(() {
                                selectedDate = picked;
                              });
                            }
                          },
                          child: Text(
                            '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Mock assignment logic
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Service assigned successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.of(context).pop();
                  },
                  child: const Text('Assign Service'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Mock function to modify service limits
  void _modifyLimits(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Modify Service Limits'),
          content: const Text('Functionality to modify service limits would be implemented here with real data.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              // Navigate to home screen with a test user email
              context.push('/home', extra: 'admin@example.com');
            },
            tooltip: 'View User Dashboard',
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications')),
              );
            },
          ),
        ],      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Overview', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                _InfoCard(
                    title: 'Total Clients',
                    value: totalClients.toString(),
                    icon: Icons.person,
                    color: Colors.blue
                ),
                _InfoCard(
                    title: 'Active Services',
                    value: activeServices.toString(),
                    icon: Icons.build,
                    color: Colors.green
                ),
                _InfoCard(
                    title: 'Pending Requests',
                    value: pendingRequests.toString(),
                    icon: Icons.pending_actions,
                    color: Colors.orange
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _InfoCard(
                    title: 'Expiring Soon',
                    value: expiringSoon.toString(),
                    icon: Icons.warning,
                    color: Colors.red
                ),
                _InfoCard(
                    title: 'Available Services',
                    value: availableServices.length.toString(),
                    icon: Icons.widgets,
                    color: Colors.purple
                ),
                _InfoCard(
                    title: 'Monthly Revenue',
                    value: '\$${totalRevenue.toStringAsFixed(0)}',
                    icon: Icons.attach_money,
                    color: Colors.teal
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Quick Actions', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  label: 'Assign Service',
                  icon: Icons.add_task,
                  onTap: () => _assignService(context),
                  color: Colors.blue,
                ),
                _ActionButton(
                  label: 'Modify Limits',
                  icon: Icons.tune,
                  onTap: () => _modifyLimits(context),
                  color: Colors.green,
                ),
                _ActionButton(
                  label: 'Extend Service',
                  icon: Icons.calendar_today,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Service extension dialog would open here')),
                    );
                  },
                  color: Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Management', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _ManagementTile(
              label: 'User Accounts',
              icon: Icons.group,
              onTap: () => _navigate(context, '/admin/users'),
            ),
            _ManagementTile(
              label: 'Service Settings',
              icon: Icons.settings,
              onTap: () => _navigate(context, '/admin/services'),
            ),
            _ManagementTile(
              label: 'Analytics & Reports',
              icon: Icons.bar_chart,
              onTap: () => _showAnalytics(context),
            ),
            _ManagementTile(
              label: 'Billing & Payments',
              icon: Icons.payment,
              onTap: () => _navigate(context, '/admin/billing'),
            ),
            const SizedBox(height: 24),
            Text('Service Analytics', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text('Revenue by Service', style: theme.textTheme.titleMedium),
                      const SizedBox(height: 16),
                      Expanded(
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: revenueByService.length,
                          itemBuilder: (context, index) {
                            final key = revenueByService.keys.elementAt(index);
                            final value = revenueByService[key]!;
                            return Container(
                              width: 120,
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    '\$${value.toStringAsFixed(0)}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    height: (value / 5000) * 100, // Scale to fit
                                    width: 30,
                                    color: Colors.blue,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    key,
                                    style: const TextStyle(fontSize: 10),
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Recent Activity', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _RecentActivityList(),
          ],
        ),
      ),
    );
  }

  void _showAnalytics(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            padding: const EdgeInsets.all(16),
            width: MediaQuery.of(context).size.width * 0.8,
            height: MediaQuery.of(context).size.height * 0.7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Analytics Dashboard', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 16),
                Expanded(
                  child: DefaultTabController(
                    length: 3,
                    child: Column(
                      children: [
                        const TabBar(
                          tabs: [
                            Tab(text: 'Revenue'),
                            Tab(text: 'Usage'),
                            Tab(text: 'Growth'),
                          ],
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              // Revenue Tab
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  children: [
                                    Text('Monthly Revenue: \$${totalRevenue.toStringAsFixed(2)}',
                                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 16),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: revenueByService.length,
                                        itemBuilder: (context, index) {
                                          final key = revenueByService.keys.elementAt(index);
                                          final value = revenueByService[key]!;
                                          return ListTile(
                                            title: Text(key),
                                            trailing: Text('\$${value.toStringAsFixed(2)}'),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Usage Tab
                              const Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Center(
                                  child: Text('Service usage statistics would be displayed here'),
                                ),
                              ),
                              // Growth Tab
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  children: [
                                    const Text('Client Growth', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 16),
                                    Expanded(
                                      child: ListView.builder(
                                        itemCount: clientGrowth.length,
                                        itemBuilder: (context, index) {
                                          final key = clientGrowth.keys.elementAt(index);
                                          final value = clientGrowth[key]!;
                                          return ListTile(
                                            title: Text(key),
                                            trailing: Text('$value clients'),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Close'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _InfoCard({required this.title, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 36, color: color),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color color;

  const _ActionButton({required this.label, required this.icon, required this.onTap, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 28),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _ManagementTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _ManagementTile({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
      title: Text(label, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.keyboard_arrow_right),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    );
  }
}

class _RecentActivityList extends StatelessWidget {
  // Mock recent activity data
  final List<Map<String, dynamic>> recentActivities = [
    {
      'action': 'Service Assigned',
      'details': 'API Access to Jane Smith',
      'time': '2 hours ago',
      'icon': Icons.add_circle,
      'color': Colors.green,
    },
    {
      'action': 'Usage Limit Increased',
      'details': 'Cloud Storage for Acme Corp (+100GB)',
      'time': 'Yesterday',
      'icon': Icons.trending_up,
      'color': Colors.blue,
    },
    {
      'action': 'Service Extended',
      'details': 'Premium Support for John Doe (30 days)',
      'time': '2 days ago',
      'icon': Icons.calendar_today,
      'color': Colors.orange,
    },
    {
      'action': 'Service Revoked',
      'details': 'Data Analytics from Test Company',
      'time': '3 days ago',
      'icon': Icons.remove_circle,
      'color': Colors.red,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: recentActivities.map((activity) {
            return ListTile(
              leading: Icon(
                activity['icon'],
                color: activity['color'],
              ),
              title: Text(activity['action'], style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(activity['details']),
              trailing: Text(activity['time'], style: TextStyle(color: Colors.grey[600])),
            );
          }).toList(),
        ),
      ),
    );
  }
}
