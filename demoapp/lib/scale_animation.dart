import 'package:flutter/material.dart';

class ScaleDemoScreen extends StatefulWidget {
  const ScaleDemoScreen({super.key});

  @override
  State<ScaleDemoScreen> createState() => _ScaleDemoScreenState();
}

class _ScaleDemoScreenState extends State<ScaleDemoScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.fastOutSlowIn,
    );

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
      appBar: AppBar(),
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: const Padding(
            padding: EdgeInsets.all(8.0),
            child: FlutterLogo(size: 150.0),
          ),
        ),
      ),
    );
  }
}

class CustomScaleExample extends StatefulWidget {
  const CustomScaleExample({super.key});

  @override
  State<CustomScaleExample> createState() => _CustomScaleExampleState();
}

class _CustomScaleExampleState extends State<CustomScaleExample>
    with SingleTickerProviderStateMixin {
  late AnimationController
  _controller; //controls duration, repeation properties
  late Animation<double> _animation; // handles smooth ui transition

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 0.25,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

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
      appBar: AppBar(),
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            return Transform.scale(
              scale: _animation.value,
              child: FlutterLogo(size: 150),
            );
          },
        ),
      ),
    );
  }
}
