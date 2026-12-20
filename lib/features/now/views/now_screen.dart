import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:burning_man_app/features/media/presentation/video_view_model.dart';
import 'package:provider/provider.dart';

// List of Live Videos
final liveVideos = [
  {
    'url': 'https://youtu.be/T28Umf_yHSk?si=Y-WzgtwY18JsKEgm',
    'title': 'Burning Man Live - Day 1'
  },
  {
    'url': 'https://youtu.be/ANOMmP1gKN8?si=y_H-9kg8NrMU-xAw',
    'title': 'Burning Man Live - Art & the Playa - Day 1'
  },
  {
    'url': 'https://youtu.be/K3Jfft0aFdg?si=JnTm_0WCr4BqQP_f',
    'title': 'Sparky things and Fire at the Burning Man 2024'
  },
  {
    'url': 'https://youtu.be/Tloc98COzk0?si=FXAkd5F9Ag7kexy_',
    'title': 'Burning Man Live - The Playa'
  },
  {
    'url': 'https://youtu.be/IvwS6BYjHG0?si=dE8W2WeXZ0o9h8fT',
    'title': 'Monolink (live) - Mayan Warrior - Burning Man 2018'
  },
  {
    'url': 'https://youtu.be/PPOuE7ogpCA?si=-jEZahHYpwGiiOtF',
    'title': 'Burning Man'
  },
  {
    'url': 'https://youtu.be/9LwBJgkNxzI?si=fTtezFPD_nNbpfAB',
    'title': 'Burning Man 2024 | Cinematic Aftermovie & Highlights, incl. Man Burning (4k)'
  },
  {
    'url': 'https://youtu.be/cMp8HhmPvEU?si=jWgcrYJy1WGVdkaT',
    'title': 'Burning Man  X PlayGround'
  },
];

// List of Highlight Videos
final highlightVideos = [
  {
    'url': 'https://youtu.be/DDy7FrYbCrE?si=rcSrLL3w7YRKfB63',
    'title': 'Preparing for the Burn'
  },
  {
    'url': 'https://youtu.be/eQ-OVsdK-hM?si=eRh6t2qSqCJj6sl3',
    'title': 'Art Installations'
  },
  {
    'url': 'https://youtu.be/9LwBJgkNxzI?si=Kmb7T38LejIoMGO-',
    'title': 'The Music of Burning Man'
  },
  {
    'url': 'https://youtu.be/t-3ErVKHgl4?si=oo4nZtTzeKwTF4C4',
    'title': 'The Burning Man Spirit'
  },
  {
    'url': 'https://youtu.be/syfZ-rEsC3o?si=N0nEarpSVD8xIRyR',
    'title': 'Anyma - Robot Heart - Burning Man'
  },
  {
    'url': 'https://youtu.be/syfZ-rEsC3o?si=N0nEarpSVD8xIRyR',
    'title': 'Walking Dreams - Burning Man 2022'
  },
  {
    'url': 'https://youtu.be/TRB9dd2341U?si=ab1cXqZbjtVoUFi7',
    'title': 'When night falls at the Burning Man'
  }
];

class NowPage extends StatelessWidget {
  const NowPage({super.key});

  // Extract video ID from the URL
  String extractVideoId(String url) {
    if (url.contains("youtube.com/live")) {
      final uri = Uri.parse(url);
      return uri.pathSegments.last.split('?').first;
    } else {
      return YoutubePlayer.convertUrlToId(url) ?? '';
    }
  }

  // Widget for Video List
  Widget buildVideoList(List<Map<String, String>> videos) {
    return ListView.builder(
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final video = videos[index];
        final videoID = extractVideoId(video['url']!);
        if (videoID.isEmpty) return const SizedBox();

        return InkWell(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => PLayerScreen(
                videoId: videoID,
                videoTitle: video['title']!,
                videoDescription: 'A detailed description of this video.',
              ),
            ));
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    YoutubePlayer.getThumbnail(videoId: videoID),
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    video['title']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                const Divider(),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // Two tabs: Live & Highlights
      child: Scaffold(
        backgroundColor: Colors.pinkAccent[50],
        appBar: AppBar(
          backgroundColor: Colors.deepOrangeAccent,
          title: const Text("Now Page"),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: Colors.white, // Active tab text color
            unselectedLabelColor: Colors.white70, // Inactive tab text color
            indicatorColor: Colors.white, // Indicator color
            indicatorWeight: 3.0, // Thickness of the tab indicator
            tabs: [
              Tab(text: "🔥 Live Videos"), //(text: "🔴 Live Videos"),
              Tab(text: "🎥 Highlights"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildVideoList(liveVideos), // Live Videos Tab
            buildVideoList(highlightVideos), // Highlights Tab
          ],
        ),
      ),
    );
  }
}


class PLayerScreen extends StatefulWidget {
  const PLayerScreen({
    super.key,
    required this.videoId,
    required this.videoTitle,
    required this.videoDescription,
  });

  final String videoId;
  final String videoTitle;
  final String videoDescription;

  @override
  State<PLayerScreen> createState() => _PLayerScreenState();
}

class _PLayerScreenState extends State<PLayerScreen> {
  late final YoutubePlayerController _controller;
  late bool isLiveStream;
  final TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isLiveStream = widget.videoId.contains("live");

    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        isLive: isLiveStream,
        disableDragSeek: isLiveStream,
      ),
    )..addListener(() {
      if (_controller.value.isReady && _controller.value.volume == 0) {
        _controller.setVolume(100);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _toggleLike() {
    context.read<VideoViewModel>().toggleLike();
  }

  void _toggleShare() {
    context.read<VideoViewModel>().toggleShare();
  }

  void _addComment() {
    context.read<VideoViewModel>().addComment(_commentController.text);
    _commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final videoViewModel = context.watch<VideoViewModel>();

    return Scaffold(
      backgroundColor: Colors.pinkAccent[50],
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        title: const Text("Now Playing"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Video Player
            YoutubePlayer(controller: _controller),

            // Space between video and content
            const SizedBox(height: 16),

            // Video Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                widget.videoTitle,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Space between title and description
            const SizedBox(height: 8),

            // Video Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                widget.videoDescription,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Space after description
            const SizedBox(height: 16),

            // Display a live video message (if applicable)
            if (isLiveStream)
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'This is a live stream. Enjoy the real-time broadcast!',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

            // Like, Comment, and Share buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    icon: Icon(
                      videoViewModel.isLiked
                          ? Icons.thumb_up
                          : Icons.thumb_up_alt_outlined,
                      color: videoViewModel.isLiked
                          ? Colors.blue
                          : Colors.black54,
                    ),
                    onPressed: _toggleLike,
                  ),
                  IconButton(
                    icon: const Icon(Icons.comment_outlined),
                    onPressed: () {
                      // Open comment section if needed (optional)
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      videoViewModel.isShared
                          ? Icons.share_outlined
                          : Icons.share,
                      color: videoViewModel.isShared
                          ? Colors.blue
                          : Colors.black54,
                    ),
                    onPressed: _toggleShare,
                  ),
                ],
              ),
            ),

            // Comment Input Field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                controller: _commentController,
                decoration: InputDecoration(
                  labelText: 'Add a comment...',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: _addComment,
                  ),
                  border: const OutlineInputBorder(),
                ),
              ),
            ),

            // Display Comments Section
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: videoViewModel.comments
                    .map((comment) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    comment,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

