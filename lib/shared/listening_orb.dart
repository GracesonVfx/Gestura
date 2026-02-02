import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gestura/core/theme.dart';

class SiriWaveOrb extends StatefulWidget {
  final bool isListening;
  
  const SiriWaveOrb({
    super.key, 
    this.isListening = true,
  });

  @override
  State<SiriWaveOrb> createState() => _SiriWaveOrbState();
}

class _SiriWaveOrbState extends State<SiriWaveOrb> with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isListening) return const SizedBox.shrink();

    return Center(
      child: SizedBox(
        width: 300,
        height: 300,
        child: Stack(
          alignment: Alignment.center,
          children: [
             // Center Glow
             Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gradientStart.withOpacity(0.6),
                    blurRadius: 50,
                    spreadRadius: 10,
                  ),
                  BoxShadow(
                    color: AppColors.gradientEnd.withOpacity(0.6),
                    blurRadius: 50,
                    spreadRadius: 10,
                    offset: const Offset(10, -10),
                  ),
                ],
              ),
             ).animate(onPlay: (c) => c.repeat(reverse: true))
             .scale(begin: const Offset(1,1), end: const Offset(1.5, 1.5), duration: 2000.ms),

            // Orbiting Blobs
            _buildOrbitingBlob(AppColors.gradientStart, 0, 120),
            _buildOrbitingBlob(AppColors.gradientEnd, pi, 120),
            _buildOrbitingBlob(Color(0xFF00FFCC), pi / 2, 80),
            _buildOrbitingBlob(Color(0xFFFF00CC), 3 * pi / 2, 80),

            // Glass Overlay for cohesion
            ClipOval(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.2),
                        Colors.white.withOpacity(0.0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ).animate().fadeIn(),
    );
  }

  Widget _buildOrbitingBlob(Color color, double startAngle, double radius) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final angle = startAngle + (_controller.value * 2 * pi);
        final x = cos(angle) * (radius + sin(_controller.value * pi) * 20); // Wobbly radius
        final y = sin(angle) * (radius + cos(_controller.value * pi) * 20);
        
        return Transform.translate(
          offset: Offset(x, y),
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.5),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.5),
                  blurRadius: 30,
                  spreadRadius: 10,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
