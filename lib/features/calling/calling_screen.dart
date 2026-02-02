import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gestura/core/theme.dart';
import 'package:gestura/shared/listening_orb.dart';

class CallingScreen extends StatefulWidget {
  final String username;
  const CallingScreen({super.key, required this.username});

  @override
  State<CallingScreen> createState() => _CallingScreenState();
}

class _CallingScreenState extends State<CallingScreen> {
  bool _isMuted = false;
  bool _isSpeaker = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background Gradient Mesh
           Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark 
                      ? [AppColors.background, Color(0xFF1A1A2E)] 
                      : [AppColors.lightBackground, Colors.white],
                  ),
                ),
              ),
           ),
           
           // Animated Blobs
           Positioned(
            top: -100,
            left: -50,
            child: Container(
              width: 500,
              height: 500,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.gradientStart.withOpacity(0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(duration: 5.seconds),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Header (Back)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.keyboard_arrow_down, size: 32, color: Theme.of(context).iconTheme.color),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
                            const SizedBox(width: 6),
                            Text('Connected', style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 1),

                // Main Visual (Siri Orb)
                const SizedBox(
                  height: 300,
                  width: 300,
                  child: SiriWaveOrb(),
                ),

                const SizedBox(height: 40),

                // AI Name / Status
                Text(
                  'Gestura AI',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                 const SizedBox(height: 8),
                Text(
                  'Listening to ${widget.username}...',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const Spacer(flex: 2),

                // Control Bar
                Padding(
                  padding: const EdgeInsets.only(bottom: 60.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Mute Button
                      _buildControlBtn(
                        icon: _isMuted ? Icons.mic_off : Icons.mic,
                        isActive: _isMuted,
                        onTap: () => setState(() => _isMuted = !_isMuted),
                      ),
                      
                      // End Call
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.redAccent,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: Colors.redAccent.withOpacity(0.4), blurRadius: 20, spreadRadius: 5),
                            ],
                          ),
                          child: const Icon(Icons.call_end, color: Colors.white, size: 32),
                        ),
                      ).animate().scale(begin: const Offset(0.8, 0.8), duration: 200.ms),

                      // Speaker Button
                      _buildControlBtn(
                        icon: _isSpeaker ? Icons.volume_up : Icons.volume_off,
                        isActive: _isSpeaker,
                        onTap: () => setState(() => _isSpeaker = !_isSpeaker),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlBtn({required IconData icon, required bool isActive, required VoidCallback onTap}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 200.ms,
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: isActive 
            ? (isDark ? Colors.white : Colors.black) 
            : (isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05)),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon, 
          color: isActive 
            ? (isDark ? Colors.black : Colors.white) 
            : (isDark ? Colors.white : Colors.black),
          size: 28,
        ),
      ),
    );
  }
}
