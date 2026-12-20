import 'package:burning_man_app/features/profile/viewmodels/profile_viewmodel.dart';
import 'package:burning_man_app/features/auth/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  void _logout() async {
    await context.read<ProfileViewModel>().signOut();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var isDark = MediaQuery.of(context).platformBrightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: Text(
          "Profile",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(isDark ? Icons.wb_sunny_outlined : Icons.dark_mode_outlined),
          )
        ],
      ),
      body: StreamBuilder<Map<String, dynamic>?>(
        stream: context.read<ProfileViewModel>().userStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator()); // Show loader only while waiting
          }

          final userDoc = snapshot.data ?? {};
          final profileViewModel = context.read<ProfileViewModel>();
          String email = userDoc['email'] ?? profileViewModel.email;
          bool isGoogleUser = profileViewModel.isGoogleUser;
          String username = isGoogleUser ? "" : userDoc['username'] ?? "User";
          String profilePic = userDoc['profilePic'] ?? "";

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundImage: _image != null
                        ? FileImage(_image!)
                        : (profilePic.isNotEmpty
                        ? NetworkImage(profilePic) as ImageProvider
                        : const AssetImage('assets/images/chatbot.png')),
                    child: Align(
                      alignment: Alignment.bottomRight,
                      child: Icon(Icons.camera_alt, color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                if (!isGoogleUser) Text(username, style: Theme.of(context).textTheme.headlineMedium),
                Text(email, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 10),
                SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => UpdateProfilePage(isGoogleUser: isGoogleUser)),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrangeAccent,
                      shape: const StadiumBorder(),
                    ),
                    child: const Text("Edit Profile", style: TextStyle(color: Colors.black)),
                  ),
                ),
                const SizedBox(height: 30),
                const Divider(),
                const SizedBox(height: 10),
                ProfileMenuWidget(title: "Settings", icon: Icons.settings, onPress: () {}),
                ProfileMenuWidget(title: "Billing Details", icon: Icons.wallet, onPress: () {}),
                ProfileMenuWidget(title: "User Management", icon: Icons.verified_user, onPress: () {}),
                const Divider(color: Colors.grey),
                const SizedBox(height: 10),
                ProfileMenuWidget(title: "Information", icon: Icons.info, onPress: () {}),
                ProfileMenuWidget(
                  title: "Logout",
                  icon: Icons.logout,
                  textColor: Colors.red,
                  endIcon: false,
                  onPress: _logout,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}




class ProfileMenuWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onPress;
  final bool endIcon;
  final Color? textColor;

  const ProfileMenuWidget({
    Key? key,
    required this.title,
    required this.icon,
    required this.onPress,
    this.endIcon = true,
    this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onPress,
      leading: Icon(icon, color: Colors.deepOrangeAccent),
      title: Text(title, style: TextStyle(color: textColor)),
      trailing: endIcon ? const Icon(Icons.arrow_forward_ios, size: 18.0, color: Colors.grey) : null,
    );
  }
}



class UpdateProfilePage extends StatefulWidget {
  final bool isGoogleUser;

  const UpdateProfilePage({super.key, required this.isGoogleUser});

  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();

  bool isGoogleUser = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final viewModel = context.read<ProfileViewModel>();
    await viewModel.loadProfile();
    if (!mounted) return;
    final profile = viewModel.profile ?? const <String, dynamic>{};
    setState(() {
      usernameController.text = profile['username']?.toString() ?? '';
      emailController.text = profile['email']?.toString() ?? viewModel.email;
      isGoogleUser = viewModel.isGoogleUser;
    });
  }

  Future<void> _updateProfile() async {
    final success = await context.read<ProfileViewModel>().updateProfile(
      username: isGoogleUser ? null : usernameController.text.trim(),
      email: isGoogleUser ? null : emailController.text.trim(),
      oldPassword: oldPasswordController.text.trim(),
      newPassword: newPasswordController.text.trim(),
    );
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(success ? 'Profile updated successfully!' : 'Error updating profile')),
    );
    if (success) Navigator.pop(context);
  }

  /// ✅ **Re-usable TextField Widget**
  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool isPassword = false, bool enabled = true}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.deepOrangeAccent),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Update Profile"), backgroundColor: Colors.deepOrangeAccent),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!isGoogleUser) ...[  // ✅ Hide username field for Google users
              _buildTextField(usernameController, "Username", Icons.person),
              const SizedBox(height: 10),
            ],
            _buildTextField(emailController, "Email", Icons.email, enabled: !isGoogleUser),
            const SizedBox(height: 10),
            if (!isGoogleUser) ...[  // ✅ Hide password fields for Google users
              _buildTextField(oldPasswordController, "Current Password", Icons.lock, isPassword: true),
              const SizedBox(height: 10),
              _buildTextField(newPasswordController, "New Password", Icons.lock, isPassword: true),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _updateProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrangeAccent,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}



