import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gestura/core/theme.dart';

class TranslationScreen extends StatefulWidget {
  const TranslationScreen({super.key});

  @override
  State<TranslationScreen> createState() => _TranslationScreenState();
}

class _TranslationScreenState extends State<TranslationScreen> {
  bool isTextToSign = true;
  final TextEditingController _textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isTextToSign ? 'Text -> Sign' : 'Sign -> Text'),
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.rotate),
            onPressed: () {
              setState(() {
                isTextToSign = !isTextToSign;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Animation Display Area (Top Half)
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.1),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isTextToSign ? FontAwesomeIcons.hands : FontAwesomeIcons.closedCaptioning,
                    size: 80,
                    color: AppColors.primary,
                  )
                      .animate(target: isTextToSign ? 1 : 0)
                      .scale(duration: 400.ms)
                      .then()
                      .shake(hz: 2),
                  const SizedBox(height: 20),
                  Text(
                    isTextToSign
                        ? 'Sign Animation Display'
                        : 'Recognized Text appears here',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                ],
              ),
            ),
          ),

          // Input Area (Bottom Half)
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                children: [
                  if (isTextToSign) ...[
                    TextField(
                      controller: _textController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Type text to translate...',
                        hintStyle: TextStyle(color: AppColors.textSecondary),
                        filled: true,
                        fillColor: AppColors.background,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          icon: const Icon(FontAwesomeIcons.circleArrowRight, color: AppColors.primary),
                          onPressed: () {
                            // Trigger Animation (Mock)
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Translating...')),
                            );
                          },
                        ),
                      ),
                    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                         _ActionButton(
                          icon: FontAwesomeIcons.microphone,
                          label: 'Speak',
                          onTap: () {},
                        ),
                        const SizedBox(width: 20),
                         _ActionButton(
                          icon: FontAwesomeIcons.image,
                          label: 'Image',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ] else ...[
                    // Sign to Text Controls
                    const Spacer(),
                    Container(
                      height: 80,
                      width: 80,
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.error.withOpacity(0.4),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(FontAwesomeIcons.video, color: Colors.white, size: 32),
                        onPressed: () {},
                      ),
                    ).animate(onPlay: (controller) => controller.repeat(reverse: true)).scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1)),
                    const SizedBox(height: 10),
                    Text('Tap to Start Camera', style: Theme.of(context).textTheme.bodyMedium),
                    const Spacer(),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.surfaceLight),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
