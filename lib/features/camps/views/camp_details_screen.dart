import 'package:flutter/material.dart';

class CampDetailsScreen extends StatelessWidget {
  const CampDetailsScreen({super.key, required this.camp});

  final Map<String, dynamic> camp;

  @override
  Widget build(BuildContext context) {
    final location = camp['location'];
    return Scaffold(
      appBar: AppBar(
        title: Text(camp['name']?.toString() ?? 'Camp'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            camp['name']?.toString() ?? 'No Name',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          _CampField(label: 'Hometown', value: camp['hometown']?.toString()),
          _CampField(label: 'Description', value: camp['description']?.toString()),
          _CampField(
            label: 'Location',
            value: location is Map ? location['string']?.toString() : null,
          ),
          _CampField(label: 'Website', value: camp['url']?.toString()),
          _CampField(label: 'Contact Email', value: camp['contact_email']?.toString()),
        ],
      ),
    );
  }
}

class _CampField extends StatelessWidget {
  const _CampField({required this.label, this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    if (value == null || value!.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text('$label: $value'),
    );
  }
}

