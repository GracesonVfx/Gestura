import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gestura/core/theme.dart';
import 'package:gestura/core/theme_notifier.dart'; // Import notifier
import 'package:gestura/features/calling/calling_screen.dart'; // Import calling screen
import 'package:gestura/features/dictionary/dictionary_screen.dart';
import 'package:gestura/features/translation/translation_screen.dart';
import 'package:gestura/main.dart'; // To access global themeNotifier
import 'package:gestura/shared/animated_navigation_card.dart';
import 'package:gestura/shared/listening_orb.dart';

class HomeScreen extends StatefulWidget {
  final String username;
  
  const HomeScreen({super.key, this.username = 'User'});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isListening = false;
  final TextEditingController _textController = TextEditingController();

  void _toggleListening() {
    setState(() {
      _isListening = !_isListening;
    });
  }

  void _startCall() {
     Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => 
          CallingScreen(username: widget.username),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background Gradients (Dynamic based on theme)
           Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.gradientEnd.withOpacity(isDark ? 0.2 : 0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ).animate(onPlay: (c) => c.repeat(reverse: true))
             .scale(begin: const Offset(1,1), end: const Offset(1.2, 1.2), duration: 4000.ms),
          ),
          Positioned(
            bottom: 100,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.gradientStart.withOpacity(isDark ? 0.15 : 0.1),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Main Content
          SafeArea(
            child: Column(
              children: [
                // Top Bar
               _buildTopBar(),

                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Normal Content (Fade out when listening)
                      AnimatedOpacity(
                        duration: 500.ms,
                        opacity: _isListening ? 0.0 : 1.0,
                        child: IgnorePointer(
                          ignoring: _isListening,
                          child: _buildDashboard(context),
                        ),
                      ),

                      // Listening State
                      if (_isListening)
                        Positioned.fill(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SiriWaveOrb(), // Verified new class name
                              const SizedBox(height: 40),
                              Text(
                                'Speak your thoughts\n${widget.username}',
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.displayMedium,
                              ).animate().fadeIn().moveY(begin: 10, end: 0),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),

                // Bottom Bar
                _buildBottomBar(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Pro Button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text('Get Pro', style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),

          // Actions
          Row(
            children: [
               // Theme Toggle
               IconButton(
                icon: Icon(
                  themeNotifier.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  color: Theme.of(context).iconTheme.color,
                ),
                onPressed: () => themeNotifier.toggleTheme(),
              ),
               CircleAvatar(
                radius: 20,
                backgroundColor: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
                child: Icon(FontAwesomeIcons.user, color: Theme.of(context).colorScheme.onSurface, size: 18),
              ),
            ],
          ),
        ],
      ).animate().fadeIn().slideY(begin: -0.5, end: 0),
    );
  }

  Widget _buildDashboard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 1),
          Text(
            'Hello ${widget.username}',
            style: Theme.of(context).textTheme.displayLarge,
          ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.1, end: 0),
          
          Text(
            'How can I help\nyou today?',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8),
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 600.ms).slideX(begin: -0.1, end: 0),
          
          const SizedBox(height: 16),
          Text(
            'Start a conversation or choose an option below.',
            style: Theme.of(context).textTheme.bodyMedium,
          ).animate().fadeIn(delay: 400.ms),

          const Spacer(flex: 2),

          Row(
            children: [
              Expanded(
                child: _buildGlassCard(
                  context,
                  title: 'Dictionary',
                  icon: FontAwesomeIcons.bookOpen,
                  color: AppColors.secondary,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DictionaryScreen())),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildGlassCard(
                  context,
                  title: 'Translate',
                  icon: FontAwesomeIcons.language,
                  color: AppColors.accent,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TranslationScreen())),
                ),
              ),
            ],
          ).animate().fadeIn(delay: 600.ms).moveY(begin: 30, end: 0),
           
           const SizedBox(height: 16),

           // Calling Card
           _buildGlassCard(
              context,
              title: 'Start Call',
              icon: FontAwesomeIcons.phone,
              color: AppColors.primary,
              height: 100,
              onTap: _startCall, // Implementation of calling module
            ).animate().fadeIn(delay: 700.ms).moveY(begin: 30, end: 0),
          
          const Spacer(flex: 1),
        ],
      ),
    );
  }

  Widget _buildGlassCard(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onTap, double height = 120}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            height: height,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? AppColors.glassBackground : AppColors.lightGlassBackground,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: isDark ? AppColors.glassBorder : AppColors.lightGlassBorder),
            ),
            child: Row( // Using Row now to support full width better if needed
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Icon(icon, color: color, size: 28),
                     Text(
                        title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
                      ),
                   ],
                ),
                if (height < 120) // Arrow for horizontal cards
                  Icon(Icons.arrow_forward_ios, color: Theme.of(context).iconTheme.color?.withOpacity(0.5), size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.glassBackground,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: Row(
              children: [
                // Listening Trigger
                GestureDetector(
                  onTap: _toggleListening,
                  child: Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: _isListening 
                          ? [AppColors.textSecondary, AppColors.textPrimary] 
                          : [AppColors.gradientStart, AppColors.gradientEnd],
                      ),
                      boxShadow: [
                         BoxShadow(
                          color: (_isListening ? Colors.white : AppColors.primary).withOpacity(0.3),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Icon(
                      _isListening ? Icons.close : Icons.mic, 
                      color: Colors.black, // Dark icon for contrast
                    ),
                  ),
                ),
                
                const SizedBox(width: 12),
                
                // Text Input
                Expanded(
                  child: _isListening
                      ? Text(
                          'Tap to stop...',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ).animate().fadeIn()
                      : TextField(
                          controller: _textController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Write down instead...',
                            hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.5),
                            ),
                            border: InputBorder.none,
                          ),
                        ).animate().fadeIn(),
                ),

                const SizedBox(width: 12),
                
                // Send/Attach Button (Visual only for now)
                if (!_isListening)
                  IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white),
                    onPressed: () {},
                  ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(delay: 800.ms).moveY(begin: 50, end: 0);
  }
}
