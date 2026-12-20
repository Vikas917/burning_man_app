import 'package:flutter/material.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:burning_man_app/features/shorts/presentation/shorts_view_model.dart';
import 'package:provider/provider.dart';

class ShortsPage extends StatefulWidget {
  @override
  _ShortsPageState createState() => _ShortsPageState();
}

class _ShortsPageState extends State<ShortsPage> {
  final List<String> videos = [
    'https://youtube.com/shorts/gwOGBXWlroY?si=XZyexWx4_twtMV3t',
    'https://youtube.com/shorts/WLRkLXrFCIY?si=4tvYLyoESceEieem',
    'https://youtube.com/shorts/lBIdtVyuDIQ?si=C0pQXA-MSV1xYF2v',
    'https://youtube.com/shorts/1Cum8dIwTqA?si=vuLNaQZpcnuJBJ_d',
    'https://youtube.com/shorts/mGlA3hfh_O0?si=Rt7worwkAsgP_1EZ',
  ];

  late SwiperController _swiperController;
  List<YoutubePlayerController> _youtubeControllers = [];
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _swiperController = SwiperController();
    _initializeControllers();
  }

  void _initializeControllers() {
    _youtubeControllers = videos.map((url) {
      String videoId = extractVideoId(url);
      return YoutubePlayerController(
        initialVideoId: videoId,
        flags: YoutubePlayerFlags(
          autoPlay: false,  // Set to false initially
          mute: false,
          loop: true,
        ),
      );
    }).toList();

    // Play the first video automatically
    Future.delayed(Duration(milliseconds: 500), () {
      _youtubeControllers[_currentIndex].play();
    });
  }

  @override
  void dispose() {
    _swiperController.dispose();
    for (var controller in _youtubeControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: Colors.black,
          child: Stack(
            children: [
              GestureDetector(
                onVerticalDragUpdate: (details) {
                  if (details.primaryDelta! < -10) {
                    _swiperController.next();
                  } else if (details.primaryDelta! > 10) {
                    _swiperController.previous();
                  }
                },
                child: Swiper(
                  controller: _swiperController,
                  itemBuilder: (BuildContext context, int index) {
                    return ContentScreen(controller: _youtubeControllers[index]);
                  },
                  itemCount: videos.length,
                  scrollDirection: Axis.vertical,
                  onIndexChanged: (index) {
                    context.read<ShortsViewModel>().selectIndex(index);
                    _youtubeControllers[index].play();
                  },
                ),
              ),
              Positioned(
                top: 20,
                left: 20,
                child: Text(
                  'BurnTech Shorts',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ),
              Positioned(
                top: 20,
                right: 20,
                child: Icon(Icons.camera_alt, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String extractVideoId(String url) {
    final Uri uri = Uri.parse(url);
    return uri.pathSegments.isNotEmpty ? uri.pathSegments.last : '';
  }
}

class ContentScreen extends StatelessWidget {
  final YoutubePlayerController controller;

  const ContentScreen({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        YoutubePlayer(
          controller: controller,
          showVideoProgressIndicator: true,
        ),
        GestureDetector(
          onDoubleTap: () {},
          child: OptionsScreen(),
        ),
      ],
    );
  }
}

class OptionsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  SizedBox(height: 110),
                  Row(
                    children: [
                      CircleAvatar(
                        child: Icon(Icons.person, size: 18, color: Colors.white),
                        radius: 16,
                      ),
                      SizedBox(width: 6),
                      Text('sandy_white02', style: TextStyle(color: Colors.white)),
                      SizedBox(width: 10),
                      Icon(Icons.verified, size: 15, color: Colors.white),
                      SizedBox(width: 6),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          side: BorderSide(color: Colors.white, width: 1.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: Text('Follow', style: TextStyle(color: Colors.white)),
                      )
                    ],
                  ),
                  SizedBox(width: 6),
                  Text('Nature is beautiful and fast 💙❤💛 ..', style: TextStyle(color: Colors.white)),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.music_note, size: 15, color: Colors.white),
                      Text('Original Audio - some music track--', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.favorite_outline, color: Colors.white),
                  Text('601k', style: TextStyle(color: Colors.white)),
                  SizedBox(height: 20),
                  Icon(Icons.comment_rounded, color: Colors.white),
                  Text('1123', style: TextStyle(color: Colors.white)),
                  SizedBox(height: 20),
                  Transform(
                    transform: Matrix4.rotationZ(5.8),
                    child: Icon(Icons.send, color: Colors.white),
                  ),
                  SizedBox(height: 50),
                  Icon(Icons.more_vert, color: Colors.white),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
