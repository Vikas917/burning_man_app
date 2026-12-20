import '../../auth/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:gif_view/gif_view.dart';

class HomeScreenPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full-screen GIF as background
          Positioned.fill(
            child: GifView.asset(
              "assets/videos/animation.gif",
              fit: BoxFit.cover, // Ensure it covers the entire screen
              frameRate: 30, // Optional: Adjust frame rate
            ),
          ),

          // Centered Column containing the text and button
          // Centered Column containing the text and button
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Beautifully styled welcome text with gradient
                ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return LinearGradient(
                      colors: [Colors.orange, Colors.pink],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds);
                  },
                  child: Text(
                    "Welcome to BurnTech",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                      shadows: [
                        Shadow(
                          blurRadius: 10.0,
                          color: Colors.black.withValues(alpha: 0.6),
                          offset: Offset(5, 5),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 30), // Space between text and button

                // Beautifully styled Get Started button with rounded corners and elevated effect
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginScreen(),
                      ),
                    );
                    // Add your onPressed functionality here
                    print("Get Started Button Pressed");
                  },
                  child: Text("Get Started", style: TextStyle(fontSize: 20)),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.orange, // Text color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30), // Rounded corners
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    elevation: 5, // Elevated shadow effect
                    shadowColor: Colors.black.withValues(alpha: 0.3),
                    textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}