// ignore_for_file: file_names

import 'package:flutter/material.dart';

import 'FaqScreen.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  // ================================================================
  // COLORS
  // ================================================================

  static const Color purple = Color(0xFF57489E);
  static const Color purpleLight = Color(0xFF7654D9);

  static const Color textPrimary = Color(0xFF17134F);
  static const Color textSecondary = Color(0xFF716C9B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // LIGHT LAVENDER BACKGROUND
      backgroundColor: const Color(0xFFF7F5FF),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // ============================================================
              // HEADER
              // ============================================================

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  2,
                  8,
                  16,
                  10,
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 40,
                      ),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: textPrimary,
                        size: 24,
                      ),
                    ),

                    const SizedBox(width: 8),

                    const Expanded(
                      child: Text(
                        'Help & Support',
                        style: TextStyle(
                          color: textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ============================================================
              // SUBTITLE
              // ============================================================

              const Padding(
                padding: EdgeInsets.only(
                  left: 64,
                  right: 20,
                  bottom: 12,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "We're here to help you 💗",
                    style: TextStyle(
                      color: textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),

              // ============================================================
              // CONTENT
              // ============================================================

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  5,
                  16,
                  25,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 5),

                    // ======================================================
                    // 1. SOS & EMERGENCY HELP
                    // ======================================================

                    _HelpCard(
                      icon: Icons.sos_rounded,
                      iconColor: const Color(0xFFFF3D61),
                      iconBackground: const Color(0xFFFFE4EA),
                      title: 'SOS & Emergency Help',
                      subtitle: 'Learn how SafeAura SOS works',
                      onTap: () {
                        _showInfo(
                          context,
                          'SOS & Emergency Help',
                          'When you trigger SOS, SafeAura sends an emergency alert and your current live location to your saved emergency contacts.',
                        );
                      },
                    ),

                    // ======================================================
                    // 2. HOW TO USE SAFE AURA
                    // ======================================================

                    _HelpCard(
                      icon: Icons.menu_book_rounded,
                      iconColor: const Color(0xFF6040C0),
                      iconBackground: const Color(0xFFECE5FF),
                      title: 'How to Use SafeAura',
                      subtitle: 'Step-by-step guide to SafeAura',
                      onTap: () {
                        _showInfo(
                          context,
                          'How to Use SafeAura',
                          'Use the Home screen to access SOS, emergency contacts, live location and other safety features.',
                        );
                      },
                    ),

                    // ======================================================
                    // 3. FAQ
                    // ======================================================

                    _HelpCard(
                      icon: Icons.help_outline_rounded,
                      iconColor: const Color(0xFF1685D1),
                      iconBackground: const Color(0xFFE0F1FF),
                      title: 'Frequently Asked Questions',
                      subtitle: 'Find answers to common questions',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FaqScreen(),
                          ),
                        );
                      },
                    ),

                    // ======================================================
                    // 4. TROUBLESHOOTING
                    // ======================================================

                    _HelpCard(
                      icon: Icons.build_rounded,
                      iconColor: const Color(0xFF159B76),
                      iconBackground: const Color(0xFFDFF6EF),
                      title: 'Troubleshooting',
                      subtitle: 'Fix common app and permission issues',
                      onTap: () {
                        _showInfo(
                          context,
                          'Troubleshooting',
                          'Make sure your internet connection is active and required permissions such as location and notifications are enabled.',
                        );
                      },
                    ),

                    // ======================================================
                    // 5. CONTACT SUPPORT
                    // ======================================================

                    _HelpCard(
                      icon: Icons.chat_bubble_rounded,
                      iconColor: const Color(0xFFFF633F),
                      iconBackground: const Color(0xFFFFE5DE),
                      title: 'Contact Support',
                      subtitle: 'Get in touch with our support team',
                      onTap: () {
                        _showInfo(
                          context,
                          'Contact Support',
                          'Our support team is here to help you with SafeAura-related questions and issues.',
                        );
                      },
                    ),

                    // ======================================================
                    // 6. REPORT A PROBLEM
                    // ======================================================

                    _HelpCard(
                      icon: Icons.bug_report_rounded,
                      iconColor: const Color(0xFFE92D55),
                      iconBackground: const Color(0xFFFFE3EA),
                      title: 'Report a Problem',
                      subtitle: 'Tell us about an issue you are facing',
                      onTap: () {
                        _showInfo(
                          context,
                          'Report a Problem',
                          'Please describe the problem you are facing so it can be reviewed and resolved.',
                        );
                      },
                    ),

                    // ======================================================
                    // 7. SEND FEEDBACK
                    // ======================================================

                    _HelpCard(
                      icon: Icons.lightbulb_rounded,
                      iconColor: const Color(0xFF5B32B5),
                      iconBackground: const Color(0xFFEDE5FF),
                      title: 'Send Feedback',
                      subtitle: 'Help us improve SafeAura',
                      onTap: () {
                        _showInfo(
                          context,
                          'Send Feedback',
                          'Your feedback helps us make SafeAura safer and easier to use.',
                        );
                      },
                    ),

                    const SizedBox(height: 8),

                    // ======================================================
                    // SAFETY MESSAGE
                    // ======================================================

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 22,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0ECFF),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.shield_rounded,
                            color: purple,
                            size: 30,
                          ),

                          SizedBox(height: 8),

                          Text(
                            'Your safety matters to us.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: purple,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "We're always here to support you.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: textSecondary,
                              fontSize: 13,
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            '💗',
                            style: TextStyle(
                              fontSize: 19,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================================================================
  // INFORMATION BOTTOM SHEET
  // ================================================================

  static void _showInfo(
    BuildContext context,
    String title,
    String message,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            24,
            24,
            24,
            30,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                message,
                style: const TextStyle(
                  color: textSecondary,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: purple,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Got it',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================================
// HELP CARD - INCREASED SIZE
// ============================================================================

class _HelpCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _HelpCard({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const Color cardSubtitleColor = Color(0xFF716C9B);

    return Container(
      width: double.infinity,

      // Cards ke beech spacing badhai
      margin: const EdgeInsets.only(bottom: 11),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE5E0F1),
          width: 1,
        ),
      ),

      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),

        child: Padding(
          // Card ke andar extra space
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 14,
          ),

          child: Row(
            children: [
              // ==========================================================
              // ICON CIRCLE
              // ==========================================================

              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 27,
                ),
              ),

              const SizedBox(width: 14),

              // ==========================================================
              // TITLE + SUBTITLE
              // ==========================================================

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: cardSubtitleColor,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // ==========================================================
              // RIGHT ARROW
              // ==========================================================

              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Color(0xFF817AA8),
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}