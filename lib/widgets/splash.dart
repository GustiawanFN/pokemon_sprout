import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:pokemon_sprout/routes/main_routes.dart';

import 'package:pokemon_sprout/widgets/containers.dart';
import 'package:pokemon_sprout/widgets/images.dart';

class CircleRevealPage extends StatefulWidget {
  const CircleRevealPage({super.key});

  @override
  State<CircleRevealPage> createState() => _CircleRevealPageState();
}

class _CircleRevealPageState extends State<CircleRevealPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _reveal;
  late Animation<double> _logoFade;
  late Animation<double> _logoScale;
  late Animation<double> _auraPulse;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 3));

    _reveal = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.10, 0.56, curve: Curves.easeInOut),
    );

    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.34, 1.0, curve: Curves.easeOut),
    );

    _logoScale = Tween<double>(begin: 0.70, end: 1.00).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.38, 1.0, curve: Curves.easeOutBack),
      ),
    );

    _auraPulse = Tween<double>(begin: 0.82, end: 1.22).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.40, 1.0, curve: Curves.easeInOutSine),
      ),
    );

    _controller.forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        RouteHabitat.navigate(context);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String copy = "Pokemon Sprout";

    return Scaffold(
      backgroundColor: Colors.red.shade700,
      body: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _reveal,
            builder: (_, child) {
              final size = MediaQuery.of(context).size;
              final maxRadius = sqrt(size.width * size.width + size.height * size.height);

              return ClipPath(
                clipper: CircleReveal(radius: _reveal.value * maxRadius),
                child: Container(color: Colors.white),
              );
            },
          ),

          AnimatedBuilder(
            animation: _auraPulse,
            builder: (_, __) => Transform.scale(
              scale: _auraPulse.value,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 24 * _logoFade.value, sigmaY: 24 * _logoFade.value),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.58,
                  height: MediaQuery.of(context).size.width * 0.58,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.yellow.withOpacity(_logoFade.value * 0.38)),
                ),
              ),
            ),
          ),

          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) => Opacity(
              opacity: _logoFade.value,
              child: Transform.scale(
                scale: _logoScale.value,
                child: ContainerByScreenWidthPercentage(
                  widthPercentage: 0.63,
                  child: const ImageSVG(filename: "pokemon_logo", width: 100, height: 100),
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 55,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (_, __) => Opacity(
                opacity: _logoFade.value,
                child: Text("©2025 $copy - FNG", style: const TextStyle(fontSize: 14, color: Colors.black)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CircleReveal extends CustomClipper<Path> {
  final double radius;
  CircleReveal({required this.radius});

  @override
  Path getClip(Size size) => Path()..addOval(Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: radius));

  @override
  bool shouldReclip(covariant CircleReveal old) => old.radius != radius;
}
