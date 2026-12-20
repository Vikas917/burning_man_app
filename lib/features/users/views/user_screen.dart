import 'package:burning_man_app/features/users/presentation/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserApiPage extends StatefulWidget {
  const UserApiPage({super.key});

  @override
  State<UserApiPage> createState() => _UserApiPageState();
}

class _UserApiPageState extends State<UserApiPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<UserViewModel>();

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        title: const Text('Burning Man Users'),
      ),
      body: viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : viewModel.users.isEmpty
              ? const Center(child: Text('No users available'))
              : ListView.builder(
                  itemCount: viewModel.users.length,
                  itemBuilder: (context, index) {
                    final user = viewModel.users[index];
                    final name = user['name'] ?? 'No Name';
                    final imageUrl = user['profile_picture'] ?? '';
                    final email = user['phone_number'] ?? '';

                    return ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: imageUrl.isNotEmpty
                            ? Image.network(imageUrl)
                            : const Icon(Icons.person),
                      ),
                      title: Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      subtitle: Text(email),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => PatientDetailPage(user: user)),
                        );
                      },
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: viewModel.fetchUsers,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

class PatientDetailPage extends StatelessWidget {
  final dynamic user;

  const PatientDetailPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final name = user['name'] ?? 'No Name';
    final imageUrl = user['profile_picture'] ?? '';
    final phoneNumber = user['phone_number'] ?? 'No Phone Number';
    final emergencyContact = user['emergency_contact'] ?? 'No Emergency Contact';
    final insuranceType = user['insurance_type'] ?? 'No Insurance';
    final diagnosisHistory = user['diagnosis_history'] ?? [];

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        title: Text(name),
      ),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildListDelegate(
              [
                // Profile Picture
                ClipRRect(
                  borderRadius: BorderRadius.circular(125), // Rounded profile picture
                  child: imageUrl.isNotEmpty
                      ? Image.network(
                    imageUrl,
                    width: 250,
                    height: 250,
                    fit: BoxFit.cover,
                  )
                      : const Icon(Icons.person, size: 150), // Default icon if no image
                ),
                const SizedBox(height: 16),
                // Patient Details
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        'Name:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(name, style: TextStyle(fontSize: 18)),
                      const SizedBox(height: 8),

                      // Phone Number
                      Text(
                        'Phone:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(phoneNumber, style: TextStyle(fontSize: 18)),
                      const SizedBox(height: 8),

                      // Emergency Contact
                      Text(
                        'Emergency Contact:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(emergencyContact, style: TextStyle(fontSize: 18)),
                      const SizedBox(height: 8),

                      // Insurance Type
                      Text(
                        'Insurance:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(insuranceType, style: TextStyle(fontSize: 18)),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                // Diagnosis History Title
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'History:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final diagnosis = diagnosisHistory[index];
                return ListTile(
                  title: Text(
                    '${diagnosis['month']} ${diagnosis['year']}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Blood Pressure: ${diagnosis['blood_pressure']}',
                    style: TextStyle(fontSize: 16),
                  ),
                );
              },
              childCount: diagnosisHistory.length,
            ),
          ),
        ],
      ),
    );
  }
}


