// lib/screens/sos/sos_screen.dart
// SOS Emergency Screen
// UI updated according to the provided reference design.
// Existing routing and SOS/countdown functionality are unchanged.

// ignore_for_file: duplicate_import, unused_import

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../services/app_provider.dart';
import '../../models/alert_model.dart';
import '../../routes/app_router.dart';
import '../../widgets/app_widgets.dart';
import 'package:flutter/material.dart';
import '../services/shake_detector.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen>
    with TickerProviderStateMixin {
  Timer? _timer;

  // Animation controllers for existing SOS functionality.
  late AnimationController _ringController;
  late AnimationController _pulseController;
  late AnimationController _shakeController;

  @override
  void initState() {
    super.initState();

    _ringController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..repeat();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  // ==============================================================
  // START SOS COUNTDOWN
  // ==============================================================

  void _startCountdown() {
    final sos = context.read<SosProvider>();
    sos.startCountdown();

    _shakeController.forward(from: 0);

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (t) {
        final sosP = context.read<SosProvider>();

        if (!sosP.isCounting) {
          t.cancel();
          return;
        }

        if (sosP.countdown <= 0) {
          t.cancel();
          _triggerSOS();
        } else {
          sosP.tickCountdown();
        }
      },
    );
  }

  // ==============================================================
  // TRIGGER SOS
  // ==============================================================

  void _triggerSOS() {
    context.read<SosProvider>().tickCountdown();

    // Add SOS alert to alert history.
    context.read<AlertsProvider>().addAlert(
          AlertModel(
            id: 'sos_${DateTime.now().millisecondsSinceEpoch}',
            type: AlertType.sos,
            status: AlertStatus.active,
            triggeredAt: DateTime.now(),
            location: 'Koramangala, Bangalore',
            note: 'SOS triggered from app',
            notifiedContacts: [
              'Anjali Sharma',
              'Rahul Singh',
            ],
          ),
        );
  }

  // ==============================================================
  // CANCEL SOS COUNTDOWN
  // ==============================================================

  void _cancelCountdown() {
    _timer?.cancel();
    context.read<SosProvider>().cancelCountdown();
  }

  // ==============================================================
  // DEACTIVATE SOS
  // ==============================================================

  void _deactivate() {
    context.read<SosProvider>().deactivateSOS();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ringController.dispose();
    _pulseController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  // ==============================================================
  // MAIN SOS SCREEN
  // ==============================================================

  @override
  Widget build(BuildContext context) {
    final sos = context.watch<SosProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,

      // Existing routing is kept unchanged.
      appBar: sos.isActive || sos.isCounting
          ? null
          : AppBar(
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: AppColors.background,
              surfaceTintColor: Colors.transparent,

              // Compact header.
              toolbarHeight: 68,

              leadingWidth: 58,

              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.textPrimary,
                  size: 27,
                ),

                // EXISTING ROUTING — UNCHANGED.
                onPressed: () => context.go(AppRoutes.home),
              ),

              titleSpacing: 10,
      
              title: const Text(
                'SOS Emergency',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: Container(
        decoration: sos.isActive || sos.isCounting
            ? const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFB91C1C),
                    Color(0xFF7F1D1D),
                  ],
                ),
              )
            : null,

        child: Stack(
          children: [
            // Soft decorations for active/countdown SOS mode.
            if (sos.isActive || sos.isCounting) ...[
              Positioned(
                top: -100,
                right: -100,
                child: Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Positioned(
                bottom: 100,
                left: -50,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],

            // ======================================================
            // SCREEN STATES
            // ======================================================

            sos.isActive
                ? _ActiveSOSView(
                    onDeactivate: _deactivate,
                  )
                : sos.isCounting
                    ? _CountdownView(
                        countdown: sos.countdown,
                        onCancel: _cancelCountdown,
                        ringController: _ringController,
                      )
                    : _IdleSOSView(
                        onTrigger: _startCountdown,
                      ),
          ],
        ),
      ),
    );
  }
}

// ==================================================================
// IDLE SOS SCREEN
// ==================================================================

class _IdleSOSView extends StatelessWidget {
  final VoidCallback onTrigger;

  const _IdleSOSView({
    required this.onTrigger,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,

      // Keep the screen scrollable.
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        // Compact screen padding.
        padding: const EdgeInsets.fromLTRB(
          16,
          4,
          16,
          24,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ======================================================
            // SOS BUTTON
            // Home Screen style rings + colors
            // ======================================================

            const SizedBox(height: 18),

            Center(
              child: SizedBox(
                width: 255,
                height: 255,

                child: Stack(
                  alignment: Alignment.center,
                  children: [

                    // ------------------------------------------------
                    // OUTERMOST SOFT RED GLOW
                    // ------------------------------------------------

                    Container(
                      width: 250,
                      height: 250,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFFEEF1),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFF4058)
                                .withOpacity(0.10),
                            blurRadius: 18,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                    ),

                    // ------------------------------------------------
                    // SECOND RED RING
                    // ------------------------------------------------

                    Container(
                      width: 237,
                      height: 237,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFFDDE3),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFF4058)
                                .withOpacity(0.12),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),

                    // ------------------------------------------------
                    // THIRD RED RING
                    // ------------------------------------------------

                    Container(
                      width: 224,
                      height: 224,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFC8D1),
                      ),
                    ),

                    // ------------------------------------------------
                    // INNER SOFT RING
                    // ------------------------------------------------

                    Container(
                      width: 211,
                      height: 211,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFAEBB),
                      ),
                    ),

                    // ------------------------------------------------
                    // MAIN SOS BUTTON
                    // ------------------------------------------------

                    GestureDetector(
                      onTap: onTrigger,

                      child: Container(
                        width: 190,
                        height: 190,

                        decoration: BoxDecoration(
                          shape: BoxShape.circle,

                          // ONLY CHANGED:
                          // Inner SOS circle color.
                          gradient: const RadialGradient(
                            center: Alignment.center,
                            radius: 0.85,
                            colors: [
                              Color(0xFFFF4058),
                              Color(0xFFFF263F),
                              Color(0xFFE91E36),
                            ],
                            stops: [
                              0.0,
                              0.65,
                              1.0,
                            ],
                          ),

                          // Existing soft red glow.
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFF4058),
                              blurRadius: 18,
                              spreadRadius: 3,
                            ),
                            BoxShadow(
                              color: const Color(0xFFFFB0BA),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),

                        child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,

                          children: [


                            
                            // ----------------------------------------
                            // SOS TEXT
                            // ----------------------------------------

                            const Text(
                              'SOS',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 42,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1,
                              ),
                            ),

                            const SizedBox(height: 8),
                            // ----------------------------------------
                            // TAP TO ACTIVATE
                            // ----------------------------------------
                              
                              const Text(
                                'TAP TO ACTIVATE',
                                style: TextStyle(
                                  color: Color(0xFFFFFFFF),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  ),
                                ),
                          ],
                        ),
                        ),
                      ),
                  ],
                ),
                ),
              ),
            

            // ======================================================
            // SOS DESCRIPTION
            // ======================================================

            const SizedBox(height: 15),

            const Center(
              child: Text(
                'Tap the circle in an emergency',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 1.18,
                ),
              ),
            ),

            const SizedBox(height: 3),

            const Center(
              child: Text(
                'to send SOS alert',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 1.18,
                ),
              ),
            ),

            // ======================================================
            // EXTRA SPACE BEFORE WHAT WILL HAPPEN
            // ======================================================

            const SizedBox(height: 30),

            const Text(
              'What will happen?',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(height: 20),

            // ======================================================
            // LOCATION INFORMATION
            // ======================================================

            const _EmergencyInfoItem(
              icon: Icons.location_on_rounded,
              iconColor: Color(0xFF5636C9),
              backgroundColor: Color(0xFFF1EDFF),
              title: 'Your location will be shared',
              subtitle: 'With your emergency contacts',
            ),

            const SizedBox(height: 14),

            // ======================================================
            // ALERT INFORMATION
            // ======================================================

            const _EmergencyInfoItem(
              icon: Icons.notifications_rounded,
              iconColor: Color(0xFFF02F4A),
              backgroundColor: Color(0xFFFFEDF0),
              title: 'Alert message will be sent',
              subtitle: 'They will be notified immediately',
            ),

            const SizedBox(height: 14),

            // ======================================================
            // HELP INFORMATION
            // ======================================================

            const _EmergencyInfoItem(
              icon: Icons.phone_rounded,
              iconColor: Color(0xFF1FAE68),
              backgroundColor: Color(0xFFEAF8F1),
              title: 'Help is on the way',
              subtitle: 'Stay calm, help will reach you',
            ),

            // ======================================================
            // GAP BEFORE SAFETY CARD
            // ======================================================

            const SizedBox(height: 14),

            // ======================================================
            // FINAL SAFETY CARD
            // ======================================================

            Container(
              width: double.infinity,

              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Color(0xFFF5F1FF),
                    Color(0xFFF0EBFC),
                  ],
                ),

                borderRadius: BorderRadius.circular(21),
              ),

              child: Row(
                children: [

                  // ------------------------------------------------
                  // SAFETY ICON
                  // ------------------------------------------------

                  Container(
                    width: 60,
                    height: 60,

                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE6FF),
                      borderRadius: BorderRadius.circular(17),
                    ),

                    child: const Icon(
                      Icons.verified_user_rounded,
                      color: Color(0xFF6336D8),
                      size: 34,
                    ),
                  ),

                  const SizedBox(width: 16),

                  // ------------------------------------------------
                  // SAFETY MESSAGE
                  // ------------------------------------------------

                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        Text(
                          'Your Safety, Our Priority.',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            height: 1.18,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          'Stay connected. Stay protected.',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 1.22,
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
    );
  }
}

// ==================================================================
// EMERGENCY INFORMATION ITEM
// ==================================================================

class _EmergencyInfoItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final String title;
  final String subtitle;

  const _EmergencyInfoItem({
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        // ----------------------------------------------------------
        // SMALLER ICON CIRCLE
        // ----------------------------------------------------------

        Container(
          width: 56,
          height: 56,

          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            color: iconColor,
            size: 27,
          ),
        ),

        const SizedBox(width: 16),

        // ----------------------------------------------------------
        // INFORMATION TEXT
        // ----------------------------------------------------------

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.20,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                subtitle,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  height: 1.20,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ==================================================================
// COUNTDOWN VIEW
// ==================================================================

class _CountdownView extends StatelessWidget {
  final int countdown;
  final VoidCallback onCancel;
  final AnimationController ringController;

  const _CountdownView({
    required this.countdown,
    required this.onCancel,
    required this.ringController,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [

          // Countdown header.
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [

                const Icon(
                  Icons.sos_rounded,
                  color: Colors.white,
                  size: 30,
                ),

                const SizedBox(width: 12),

                const Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      'Emergency SOS',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),

                    Text(
                      'Alert being sent to your contacts',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                GestureDetector(
                  onTap: onCancel,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(0.15),
                      borderRadius:
                          BorderRadius.circular(12),
                    ),

                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(flex: 1),

          Container(
            width: 240,
            height: 240,

            decoration: BoxDecoration(
              color:
                  Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color:
                    Colors.white.withOpacity(0.1),
                width: 2,
              ),
            ),

            child: Center(
              child: Text(
                '$countdown',
                style: const TextStyle(
                  fontSize: 100,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),

          Text(
            'Sending alert in $countdown seconds...',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
            ),
          ),

          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

// ==================================================================
// ACTIVE SOS VIEW
// ==================================================================

class _ActiveSOSView extends StatelessWidget {
  final VoidCallback onDeactivate;

  const _ActiveSOSView({
    required this.onDeactivate,
  });

  @override
  Widget build(BuildContext context) {
    final contacts =
        context.watch<ContactsProvider>().contacts;

    return SafeArea(
      child: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [

                const Icon(
                  Icons.sos_rounded,
                  color: Colors.white,
                  size: 30,
                ),

                const SizedBox(width: 12),

                const Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Text(
                      'Emergency SOS',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),

                    Text(
                      'Alert being sent to your contacts',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                GestureDetector(
                  onTap: onDeactivate,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(0.15),
                      borderRadius:
                          BorderRadius.circular(12),
                    ),

                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: 200,
            height: 200,

            decoration: BoxDecoration(
              color:
                  Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
            ),

            child: const Center(
              child: Text(
                '1',
                style: TextStyle(
                  fontSize: 70,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Sending alert in 1 seconds...',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 40),

          Expanded(
            child: ListView(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 24,
              ),

              children: [

                _StatusGlassCard(
                  icon: Icons.chat_rounded,
                  title: 'SMS Alert Sent',
                  subtitle:
                      'Emergency message with location dispatched',
                  isCompleted: true,
                ),

                const SizedBox(height: 12),

                _StatusGlassCard(
                  icon: Icons.location_on_rounded,
                  title: 'Live Location Shared',
                  subtitle:
                      'GPS coordinates updating every 10 seconds',
                  isCompleted: true,
                ),

                const SizedBox(height: 12),

                _StatusGlassCard(
                  icon: Icons.phone_rounded,
                  title:
                      'Calling Emergency Contact',
                  subtitle:
                      'Connecting to ${contacts.isNotEmpty ? contacts.first.name : 'Emergency Contact'}...',
                  isCompleted: false,
                ),

                const SizedBox(height: 24),

                const Text(
                  'Notified',
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 8),

                Wrap(
                  spacing: 12,
                  runSpacing: 12,

                  children: contacts
                      .map(
                        (c) => Container(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),

                          decoration: BoxDecoration(
                            color:
                                Colors.white.withOpacity(0.15),
                            borderRadius:
                                BorderRadius.circular(25),
                            border: Border.all(
                              color:
                                  Colors.white.withOpacity(0.1),
                            ),
                          ),

                          child: Row(
                            mainAxisSize:
                                MainAxisSize.min,
                            children: [

                              CircleAvatar(
                                radius: 12,
                                backgroundColor:
                                    c.avatarColor
                                        .withOpacity(0.8),

                                child: Text(
                                  c.initials,
                                  style:
                                      const TextStyle(
                                    fontSize: 10,
                                    color:
                                        Colors.white,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 8),

                              Text(
                                c.name
                                    .split(' ')
                                    .first,
                                style:
                                    const TextStyle(
                                  color:
                                      Colors.white,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),

                const SizedBox(height: 40),

                GestureDetector(
                  onTap: onDeactivate,

                  child: Container(
                    height: 80,

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(0.15),
                      borderRadius:
                          BorderRadius.circular(18),
                      border: Border.all(
                        color:
                            Colors.white.withOpacity(0.2),
                      ),
                    ),

                    child: const Center(
                      child: Text(
                        "I'm Safe Now ✓",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight:
                              FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// ACTIVE SOS STATUS CARD
// ==================================================================

class _StatusGlassCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isCompleted;

  const _StatusGlassCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.isCompleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
        ),
      ),

      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),

            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white60,
                  ),
                ),
              ],
            ),
          ),

          if (isCompleted)
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.white70,
              size: 24,
            )
          else
            const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white54,
              ),
            ),
        ],
      ),
    );
  }
}