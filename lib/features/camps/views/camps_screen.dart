import 'package:burning_man_app/core/widgets/app_loader.dart';
import 'package:burning_man_app/core/widgets/error_view.dart';
import 'package:burning_man_app/features/camps/viewmodels/camps_viewmodel.dart';
import 'package:burning_man_app/features/camps/views/camp_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CampsScreen extends StatefulWidget {
  const CampsScreen({super.key});

  @override
  State<CampsScreen> createState() => _CampsScreenState();
}

class _CampsScreenState extends State<CampsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CampsViewModel>().fetchCamps();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CampsViewModel>();
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: viewModel.isLoading
          ? const AppLoader()
          : viewModel.errorMessage != null
              ? ErrorView(
                  message: viewModel.errorMessage!,
                  onRetry: viewModel.fetchCamps,
                )
              : ListView.builder(
                  itemCount: viewModel.campItems.length,
                  itemBuilder: (context, index) {
                    final camp = Map<String, dynamic>.from(
                      viewModel.campItems[index] as Map,
                    );
                    return ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(camp['name']?.toString() ?? 'No Name'),
                      subtitle: Text(camp['hometown']?.toString() ?? 'No Hometown'),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CampDetailsScreen(camp: camp),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: viewModel.fetchCamps,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

typedef CampApiPage = CampsScreen;