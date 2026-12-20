import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:preload_page_view/preload_page_view.dart';
import 'package:video_player/video_player.dart';
import 'package:share_plus/share_plus.dart';
import 'package:burning_man_app/features/media/data/media_repository.dart';

class Player extends StatelessWidget {
  final int i;
  Player({Key? key, required this.i}) : super(key: key);

  final PCC c = Get.find();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PCC>(
      initState: (x) async {
        if (!c.initializedIndexes.contains(i)) {
          await c.initializePlayer(i);
        }
      },
      builder: (_) {
        // Check if the video player is properly initialized
        if (c.videoPlayerControllers.isEmpty ||
            c.api >= c.videoPlayerControllers.length ||
            c.videoPlayerControllers[c.api] == null ||
            !c.videoPlayerControllers[c.api]!.value.isInitialized) {
          return const Center(child: CircularProgressIndicator());
        }

        // Play the video if it matches the current API
        if (i == c.api && c.videoPlayerControllers[c.api]!.value.isInitialized) {
          c.videoPlayerControllers[c.api]!.play();
        }

        return Stack(
          alignment: Alignment.bottomCenter,
          children: [
            GestureDetector(
              onTap: () {
                if (c.videoPlayerControllers[c.api]!.value.isPlaying) {
                  c.videoPlayerControllers[c.api]!.pause();
                } else {
                  c.videoPlayerControllers[c.api]!.play();
                }
              },
              child: VideoPlayer(c.videoPlayerControllers[c.api]!),
            ),
            Positioned(
              left: 10,
              bottom: 60,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "@${c.userInfo[i]['username']}",
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c.userInfo[i]['description']!,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.music_note, color: Colors.white, size: 16),
                      Text(
                        c.userInfo[i]['song']!,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Like, Comment, Share Buttons
            Positioned(
              right: 10,
              bottom: 50,
              child: Column(
                children: [
                  IconButton(
                    icon: Icon(
                      c.liked[i] ? Icons.favorite : Icons.favorite_border,
                      color: Colors.red,
                      size: 30,
                    ),
                    onPressed: () {
                      c.toggleLike(i);
                    },
                  ),
                  const Text("Like", style: TextStyle(color: Colors.white)),
                  const SizedBox(height: 10),
                  IconButton(
                    icon: const Icon(Icons.comment, color: Colors.white, size: 30),
                    onPressed: () {},
                  ),
                  const Text("Comment", style: TextStyle(color: Colors.white)),
                  const SizedBox(height: 10),
                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.white, size: 30),
                    onPressed: () {
                      Share.share(c.videoURLs[i]);
                    },
                  ),
                  const Text("Share", style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class PCC extends GetxController {
  int _api = 0;
  List<VideoPlayerController?> videoPlayerControllers = [];
  List<int> initializedIndexes = [];
  List<bool> liked = List.generate(4, (index) => false); // Track likes
  int get api => _api;

  void updateAPI(int i) {
    if (_api < videoPlayerControllers.length && videoPlayerControllers[_api] != null) {
      videoPlayerControllers[_api]!.pause();
    }
    _api = i;
    update();
  }

  final MediaRepository _mediaRepository = MediaRepository();

  Future<bool> checkVideoURL(String url) async {
    return _mediaRepository.videoUrlIsAvailable(url);
  }

  Future<void> initializePlayer(int i) async {
    if (i >= videoURLs.length) return;

    String url = videoURLs[i];
    if (!await checkVideoURL(url)) {
      print("Invalid URL: $url");
      return;
    }

    try {
      if (i >= videoPlayerControllers.length) {
        videoPlayerControllers.add(null);
      }

      var controller = VideoPlayerController.networkUrl(Uri.parse(url));
      await controller.initialize();
      controller.setLooping(true);
      videoPlayerControllers[i] = controller;
      initializedIndexes.add(i);
      update();
    } catch (e) {
      print('Error initializing video $i: $e');
    }
  }

  Future<void> disposeController(int i) async {
    if (i >= videoPlayerControllers.length || videoPlayerControllers[i] == null) return;

    await videoPlayerControllers[i]!.dispose();
    videoPlayerControllers[i] = null;
  }

  void toggleLike(int i) {
    liked[i] = !liked[i];
    update();
  }

  final List<String> videoURLs = [
    'https://samplelib.com/lib/preview/mp4/sample-5s.mp4',
    'https://samplelib.com/lib/preview/mp4/sample-10s.mp4',
    'https://samplelib.com/lib/preview/mp4/sample-15s.mp4',
    'https://samplelib.com/lib/preview/mp4/sample-20s.mp4',
  ];

  final List<Map<String, String>> userInfo = [
    {
      "username": "john_doe",
      "description": "Enjoying the sunset! 🌅",
      "song": "Sunset Lover - Petit Biscuit",
    },
    {
      "username": "sarah_arts",
      "description": "New painting in progress! 🎨",
      "song": "Chill Vibes - Lo-Fi Beats",
    },
    {
      "username": "dancer_boi",
      "description": "Freestyle dance moves 🔥",
      "song": "Dance Like No Tomorrow - DJ Remix",
    },
    {
      "username": "travel_with_me",
      "description": "Exploring the mountains 🏔️",
      "song": "Adventure Awaits - Indie Folk",
    },
  ];
}

class PreloadPage extends StatelessWidget {
  const PreloadPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final c = Get.put(PCC());
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          child: PreloadPageView.builder(
            itemBuilder: (ctx, i) {
              return Player(i: i);
            },
            onPageChanged: (i) async {
              c.updateAPI(i);
            },
            preloadPagesCount: 1,
            controller: PreloadPageController(initialPage: 0),
            itemCount: c.videoURLs.length,
            scrollDirection: Axis.vertical,
            physics: const AlwaysScrollableScrollPhysics(),
          ),
        ),
      ),
    );
  }
}

