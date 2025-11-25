import 'package:flutter/material.dart';

///| Offset begin      | Effect                              |
///| ----------------- | ----------------------------------- |
///| `Offset(-1, 0)`   | Slide from **left**                 |
///| `Offset(1, 0)`    | Slide from **right**                |
///| `Offset(0, -1)`   | Slide from **top**                  |
///| `Offset(0, 2)`    | Slide from **far bottom**           |
///| `Offset(-0.5, 0)` | Gentle slide (not off-screen fully) |

class SlideAnimationDemo extends StatefulWidget {
  const SlideAnimationDemo({super.key});

  @override
  State<SlideAnimationDemo> createState() => _SlideAnimationDemoState();
}

class _SlideAnimationDemoState extends State<SlideAnimationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1600),
    )..repeat(reverse: true);

    _slideAnimation = Tween<Offset>(
      begin: Offset(-1, 1), // from bottom-left corner
      end: Offset.zero, // End at its natural position
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.ease));

    _controller.forward(); // Starts animation once widget builds
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Slide Animation Demo')),

      body: Center(
        child: SlideTransition(
          position: _slideAnimation,

          child: FlutterLogo(size: 150),
        ),
      ),
    );
  }
}
