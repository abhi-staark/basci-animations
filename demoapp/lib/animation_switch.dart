import 'package:flutter/material.dart';

class AnimationSwitch extends StatefulWidget {
  const AnimationSwitch({super.key});

  @override
  State<AnimationSwitch> createState() => _AnimationSwitchState();
}

class _AnimationSwitchState extends State<AnimationSwitch> {
  // Separate  booleans
  bool isScaleLiked = false;
  bool isFadeLiked = false;
  bool isSlideLiked = false;
  bool isRotateLiked = false;
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ---------------- SCALE TRANSITION ----------------
            GestureDetector(
              onTap: () => setState(() => isScaleLiked = !isScaleLiked),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: isScaleLiked
                    ? const Icon(
                        Icons.favorite,
                        key: ValueKey("scale_liked"),
                        size: 90,
                        color: Colors.red,
                      )
                    : const Icon(
                        Icons.favorite_border,
                        key: ValueKey("scale_unliked"),
                        size: 90,
                      ),
              ),
            ),

            const SizedBox(height: 30),

            // ---------------- FADE TRANSITION ----------------
            GestureDetector(
              onTap: () => setState(() => isFadeLiked = !isFadeLiked),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) =>
                    FadeTransition(opacity: animation, child: child),
                child: isFadeLiked
                    ? const Icon(
                        Icons.star,
                        key: ValueKey("fade_star"),
                        size: 90,
                        color: Colors.amber,
                      )
                    : const Icon(
                        Icons.star_border,
                        key: ValueKey("fade_star_border"),
                        size: 90,
                      ),
              ),
            ),

            const SizedBox(height: 30),

            // ---------------- SLIDE TRANSITION ----------------
            GestureDetector(
              onTap: () => setState(() => isSlideLiked = !isSlideLiked),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) => SlideTransition(
                  position: Tween(
                    begin: const Offset(0, 0.4),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
                child: isSlideLiked
                    ? const Icon(
                        Icons.thumb_up,
                        key: ValueKey("slide_up"),
                        size: 90,
                        color: Colors.blue,
                      )
                    : const Icon(
                        Icons.thumb_up_outlined,
                        key: ValueKey("slide_up_outline"),
                        size: 90,
                      ),
              ),
            ),

            const SizedBox(height: 30),

            // ---------------- ROTATION TRANSITION ----------------
            GestureDetector(
              onTap: () => setState(() => isRotateLiked = !isRotateLiked),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) =>
                    RotationTransition(turns: animation, child: child),
                child: isRotateLiked
                    ? const Icon(
                        Icons.check_circle,
                        key: ValueKey("rotate_checked"),
                        size: 90,
                        color: Colors.green,
                      )
                    : const Icon(
                        Icons.check_circle_outline,
                        key: ValueKey("rotate_unchecked"),
                        size: 90,
                      ),
              ),
            ),
            // ---------------- PRO Animating Text Changes ----------------
            GestureDetector(
              onTap: () => setState(() => count++),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  "$count",
                  key: ValueKey(count),
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
