// lib/screens/profile/settings_screen.dart
// Safety feature toggles and app preferences

// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../services/app_provider.dart';
import '../../widgets/app_widgets.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const Color settingsPurple = Color(0xFF57489E);

  // =========================================================
  // SAVED SOS MESSAGE
  // =========================================================

  String sosMessage =
      'I need help! My live location is being shared with you.';

  // =========================================================
  // SAVED SOS COUNTDOWN
  // =========================================================

  int sosCountdown = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // =========================================================
      // APP BAR
      // =========================================================
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: true,
        toolbarHeight: 58,
        titleSpacing: 0,
        title: const Text(
          'Settings',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),

      body: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              20,
              5,
              20,
              28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // =====================================================
                // SAFETY FEATURES
                // =====================================================

                const _SettingsSectionLabel(
                  label: 'Safety Features',
                ),

                GlassCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [

                      _ToggleTile(
                        icon: Icons.vibration_rounded,
                        title: 'Shake to SOS',
                        subtitle:
                            'Trigger SOS by shaking your phone 3 times',
                        color: settingsPurple,
                        value: settings.shakeToSOS,
                        onChanged: (_) =>
                            settings.toggle('shakeToSOS'),
                      ),

                      _ToggleTile(
                        icon: Icons.location_on_rounded,
                        title: 'Location Tracking',
                        subtitle:
                            'Share real-time location with emergency contacts',
                        color: settingsPurple,
                        value: settings.locationTracking,
                        onChanged: (_) =>
                            settings.toggle('locationTracking'),
                        showDivider: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 21),

                // =====================================================
                // PRIVACY & SECURITY
                // =====================================================

                const _SettingsSectionLabel(
                  label: 'Privacy & Security',
                ),

                GlassCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [

                      _ToggleTile(
                        icon: Icons.fingerprint_rounded,
                        title: 'Biometric Lock',
                        subtitle:
                            'Use fingerprint or face to unlock SafeAura',
                        color: settingsPurple,
                        value: settings.biometricLock,
                        onChanged: (_) =>
                            settings.toggle('biometricLock'),
                      ),

                      _ToggleTile(
                        icon: Icons.share_location_rounded,
                        title: 'Background Tracking',
                        subtitle:
                            'Track location even when app is closed',
                        color: settingsPurple,
                        value: settings.liveTracking,
                        onChanged: (_) =>
                            settings.toggle('liveTracking'),
                        showDivider: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 21),

                // =====================================================
                // SOS CONFIGURATION
                // =====================================================

                const _SettingsSectionLabel(
                  label: 'SOS Configuration',
                ),

                GlassCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [

                      // SOS COUNTDOWN
                      _ActionTile(
                        icon: Icons.timer_rounded,
                        title: 'SOS Countdown',

                        // 👇 DYNAMIC SUBTITLE
                        subtitle:
                            '$sosCountdown seconds before alert sends',

                        color: settingsPurple,

                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: settingsPurple.withOpacity(0.10),
                            borderRadius:
                                BorderRadius.circular(
                              AppRadius.full,
                            ),
                          ),

                          // 👇 DYNAMIC COUNTDOWN
                          child: Text(
                            '$sosCountdown sec',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: settingsPurple,
                            ),
                          ),
                        ),

                        onTap: () =>
                            _showCountdownPicker(context),
                      ),

                      const Divider(
                        height: 1,
                        color: AppColors.divider,
                        indent: 70,
                      ),

                      // SOS MESSAGE
                      _ActionTile(
                        icon: Icons.message_rounded,
                        title: 'SOS Message',

                        // 👇 SAVED MESSAGE WILL SHOW HERE
                        subtitle: sosMessage,

                        color: settingsPurple,
                        onTap: () =>
                            _showMessageEditor(context),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 21),

                // =====================================================
                // NOTIFICATIONS
                // =====================================================

                const _SettingsSectionLabel(
                  label: 'Notifications',
                ),

                GlassCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [

                      _ActionTile(
                        icon: Icons.notifications_active_rounded,
                        title: 'Alert Notifications',
                        subtitle:
                            'Enabled for all alert types',
                        color: settingsPurple,
                        onTap: () {},
                      ),

                      const Divider(
                        height: 1,
                        color: AppColors.divider,
                        indent: 70,
                      ),

                      _ActionTile(
                        icon: Icons.volume_up_rounded,
                        title: 'Alarm Sound',
                        subtitle:
                            'High-pitch siren (default)',
                        color: settingsPurple,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // =========================================================
  // SOS COUNTDOWN
  // =========================================================

  void _showCountdownPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppRadius.lg,
          ),
        ),

        title: const Text(
          'SOS Countdown',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [3, 5, 10].map((sec) {
            return ListTile(
              title: Text(
                '$sec seconds',
                style: const TextStyle(),
              ),

              // =====================================================
              // RADIO BUTTON
              // =====================================================

              leading: Radio<int>(
                value: sec,

                // 👇 NOW DYNAMIC
                groupValue: sosCountdown,

                activeColor: settingsPurple,

                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      sosCountdown = value;
                    });

                    Navigator.pop(context);
                  }
                },
              ),

              // =====================================================
              // TAP ANYWHERE ON ROW
              // =====================================================

              onTap: () {
                setState(() {
                  sosCountdown = sec;
                });

                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  // =========================================================
  // SOS MESSAGE
  // =========================================================

  void _showMessageEditor(BuildContext context) {
    final ctrl = TextEditingController(
      text: sosMessage,
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppRadius.lg,
          ),
        ),

        title: const Text(
          'SOS Message',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),

        content: TextField(
          controller: ctrl,
          maxLines: 3,
          decoration: const InputDecoration(
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.white,
            hintText: 'Your SOS message...',
          ),
        ),

        actions: [
          // =====================================================
          // CANCEL
          // =====================================================

          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor:
                  const Color(0xFF57489E),
            ),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Color(0xFF57489E),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // =====================================================
          // SAVE
          // =====================================================

          ElevatedButton(
            onPressed: () {
              setState(() {
                sosMessage = ctrl.text.trim();
              });

              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  const Color(0xFF57489E),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Save',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // CLEAR HISTORY
  // Existing function retained
  // =========================================================

  void _confirmClearHistory(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppRadius.lg,
          ),
        ),
        title: const Text(
          'Clear History?',
          style: TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
        content: const Text(
          'This will permanently delete all alert history records.',
          style: TextStyle(),
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);

              ScaffoldMessenger.of(context)
                  .showSnackBar(
                const SnackBar(
                  content: Text(
                    'Alert history cleared.',
                  ),
                ),
              );
            },
            child: const Text(
              'Clear',
              style: TextStyle(
                color: settingsPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SECTION LABEL
// ============================================================================

class _SettingsSectionLabel extends StatelessWidget {
  final String label;

  const _SettingsSectionLabel({
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 3,
        bottom: 9,
      ),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: AppColors.textHint,
          letterSpacing: 1.15,
        ),
      ),
    );
  }
}

// ============================================================================
// TOGGLE TILE
// ============================================================================

class _ToggleTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showDivider;

  const _ToggleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.value,
    required this.onChanged,
    this.showDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        if (showDivider)
          const Divider(
            height: 1,
            color: AppColors.divider,
            indent: 70,
          ),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          child: Row(
            crossAxisAlignment:
                CrossAxisAlignment.center,
            children: [

              // ========================================================
              // ICON
              // ========================================================

              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius:
                      BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),

              const SizedBox(width: 12),

              // ========================================================
              // TEXT
              // ========================================================

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [

                    Text(
                      title,
                      maxLines: 1,
                      overflow:
                          TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color:
                            AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow:
                          TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10.5,
                        color:
                            AppColors.textSecondary,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // ========================================================
              // PURPLE SWITCH
              // ========================================================

              Transform.scale(
                scale: 0.90,
                child: SwitchTheme(
                  data: SwitchThemeData(

                    materialTapTargetSize:
                        MaterialTapTargetSize
                            .shrinkWrap,

                    thumbColor:
                        MaterialStateProperty
                            .resolveWith<Color?>(
                      (states) {
                        return Colors.white;
                      },
                    ),

                    trackColor:
                        MaterialStateProperty
                            .resolveWith<Color?>(
                      (states) {
                        if (states.contains(
                          MaterialState.selected,
                        )) {
                          return const Color(
                            0xFF57489E,
                          );
                        }

                        return const Color(
                          0xFFD6D6E2,
                        );
                      },
                    ),

                    trackOutlineColor:
                        MaterialStateProperty
                            .resolveWith<Color?>(
                      (states) {
                        if (states.contains(
                          MaterialState.selected,
                        )) {
                          return const Color(
                            0xFF57489E,
                          );
                        }

                        return const Color(
                          0xFF777783,
                        );
                      },
                    ),

                    trackOutlineWidth:
                        MaterialStateProperty
                            .resolveWith<double?>(
                      (states) {
                        if (states.contains(
                          MaterialState.selected,
                        )) {
                          return 0;
                        }

                        return 1.1;
                      },
                    ),
                  ),
                  child: Switch(
                    value: value,
                    onChanged: onChanged,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// ACTION TILE
// ============================================================================

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;
  final Widget? trailing;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.center,
          children: [

            // ========================================================
            // ICON
            // ========================================================

            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius:
                    BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            // ========================================================
            // TEXT
            // ========================================================

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    title,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color:
                          AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      color:
                          AppColors.textSecondary,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // ========================================================
            // TRAILING
            // ========================================================

            trailing ??
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 13,
                  color: AppColors.textHint,
                ),
          ],
        ),
      ),
    );
  }
}