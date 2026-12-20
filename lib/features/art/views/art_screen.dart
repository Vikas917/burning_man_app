import 'package:burning_man_app/core/widgets/app_loader.dart';
import 'package:burning_man_app/core/widgets/error_view.dart';
import 'package:burning_man_app/features/art/viewmodels/art_viewmodel.dart';
import 'package:burning_man_app/features/art/views/art_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ArtScreen extends StatefulWidget {
  const ArtScreen({super.key});

  @override
  State<ArtScreen> createState() => _ArtScreenState();
}

typedef ArtApiPage = ArtScreen;

class _ArtScreenState extends State<ArtScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ArtViewModel>().fetchArt();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ArtViewModel>();
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: viewModel.isLoading
          ? const AppLoader()
          : viewModel.errorMessage != null
              ? ErrorView(
                  message: viewModel.errorMessage!,
                  onRetry: viewModel.fetchArt,
                )
              : ListView.builder(
                  itemCount: viewModel.artItems.length,
                  itemBuilder: (context, index) {
                    final art = Map<String, dynamic>.from(
                      viewModel.artItems[index] as Map,
                    );
                    final imageUrl = art['image_url']?.toString();
                    return ListTile(
                      leading: imageUrl == null
                          ? const Icon(Icons.image)
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.broken_image),
                              ),
                            ),
                      title: Text(art['name']?.toString() ?? 'No Name'),
                      subtitle: Text(art['artist']?.toString() ?? 'Unknown Artist'),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ArtDetailsScreen(art: art),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: viewModel.fetchArt,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
