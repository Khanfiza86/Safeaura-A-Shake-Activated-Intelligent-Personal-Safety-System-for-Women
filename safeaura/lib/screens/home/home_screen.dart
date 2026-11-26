import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../services/app_provider.dart';
import '../../routes/app_router.dart';

// ================================================================
// HOME SCREEN
// ================================================================

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    )..forward();

    _fadeAnim = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;

    return FadeTransition(
      opacity: _fadeAnim,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ClipPath(
              clipper: _HeaderWaveClipper(),
              child: Container(
                height: 180,
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 0),
                color: const Color(0xFF49378F),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Good morning,',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    Text(
                      '${user?.name.split(' ').first ?? 'Priya'}👋',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Column(
                  children: [
                    const _SOSButton(),
                    const SizedBox(height: 16),
                    const Text(
                      'Or shake your phone to trigger instantly',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                const Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 10),

                const _QuickActionsGrid(),

                const SizedBox(height: 16),

                const _StaySafeBanner(),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// HOME HEADER WAVE
// ================================================================

class _HeaderWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, 0);
    path.lineTo(0, size.height - 35);

    path.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.5,
      size.height - 18,
    );

    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 36,
      size.width,
      size.height - 5,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// ================================================================
// SOS BUTTON
// ================================================================

class _SOSButton extends StatelessWidget {
  const _SOSButton();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => context.go(AppRoutes.sos),
        child: SizedBox(
          width: 210,
          height: 210,
          child: Stack(
            alignment: Alignment.center,
            children: [
              _circle(210, const Color(0xFFFFE8EA)),
              _circle(192, const Color(0xFFFFD9DD)),
              _circle(174, const Color(0xFFFFBFC5)),
              _circle(162, const Color(0xFFFF9CA5)),

              Container(
                width: 148,
                height: 148,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    colors: [
                      Color(0xFFFF3B45),
                      Color(0xFFE91E2B),
                    ],
                  ),
                  border: Border.all(
                    color: const Color(0xFFFF6670),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF1F32)
                          .withOpacity(0.35),
                      blurRadius: 18,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'SOS',
                      style: TextStyle(
                        fontSize: 42,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Hold to activate',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white,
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

  static Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

// ================================================================
// QUICK ACTIONS GRID
// ================================================================

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid();

  static const List<_QuickActionData> _actions = [
    _QuickActionData(
      icon: Icons.location_on_rounded,
      title: 'Share Location',
      subtitle: 'Send Live Location',
      iconColor: Color(0xFF57489E),
      iconBackground: AppColors.pastelPurple,
    ),
    _QuickActionData(
      icon: Icons.phone_in_talk_rounded,
      title: 'Fake Call',
      subtitle: 'Simulate Incoming Call',
      iconColor: AppColors.secondary,
      iconBackground: AppColors.pastelPink,
    ),
    _QuickActionData(
      icon: Icons.shield_rounded,
      title: 'Safe Route',
      subtitle: 'Find The Safest Route',
      iconColor: Colors.blue,
      iconBackground: Color(0xFFE5F0FF),
    ),
    _QuickActionData(
      icon: Icons.group_rounded,
      title: 'Emergency Contacts',
      subtitle: 'View And Manage',
      iconColor: AppColors.success,
      iconBackground: AppColors.pastelGreen,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.45,
      ),
      itemCount: _actions.length,
      itemBuilder: (context, index) {
        final action = _actions[index];

        return GestureDetector(
          onTap: () {
            if (index == 0 || index == 2) {
              context.go(AppRoutes.map);
            } else if (index == 3) {
              context.push(AppRoutes.contacts);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 9,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: action.iconBackground,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    action.icon,
                    color: action.iconColor,
                    size: 23,
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        action.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        action.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF57489E),
                  size: 21,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _QuickActionData {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color iconBackground;

  const _QuickActionData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.iconBackground,
  });
}

// ================================================================
// STAY SAFE BANNER
// ================================================================

class _StaySafeBanner extends StatelessWidget {
  const _StaySafeBanner();

  void _openSafetyTips(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const SafetyTipsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 158,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFF0EAFE),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -32,
            top: -48,
            child: _decorativeCircle(
              132,
              const Color(0xFFE7DEFF),
            ),
          ),

          Positioned(
            right: 40,
            bottom: -68,
            child: _decorativeCircle(
              126,
              const Color(0xFFE8E0FF),
            ),
          ),

          Positioned(
            left: 16,
            top: 15,
            bottom: 14,
            right: 108,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stay Safe,\nStay Aware',
                      style: TextStyle(
                        fontSize: 17,
                        height: 1.2,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF49378F),
                      ),
                    ),

                    SizedBox(height: 6),

                    Text(
                      'Simple tips to help you stay prepared wherever you go.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10.5,
                        height: 1.35,
                        color: Color(0xFF77718F),
                      ),
                    ),
                  ],
                ),

                Material(
                  color: const Color(0xFF57489E),
                  borderRadius: BorderRadius.circular(24),
                  child: InkWell(
                    onTap: () => _openSafetyTips(context),
                    borderRadius: BorderRadius.circular(24),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'View Safety Tips',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Positioned(
            right: 9,
            top: 0,
            bottom: 0,
            width: 94,
            child: _SafetyIllustration(),
          ),
        ],
      ),
    );
  }

  static Widget _decorativeCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

// ================================================================
// HOME SAFETY ILLUSTRATION
// ================================================================

class _SafetyIllustration extends StatelessWidget {
  const _SafetyIllustration();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 82,
          height: 82,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFE1D7FF),
          ),
        ),

        const Positioned(
          top: 25,
          right: 9,
          child: Icon(
            Icons.favorite_rounded,
            size: 14,
            color: Color(0xFFE99BC0),
          ),
        ),

        Container(
          width: 62,
          height: 72,
          decoration: BoxDecoration(
            color: const Color(0xFF57489E),
            borderRadius: BorderRadius.circular(23),
          ),
          child: const Icon(
            Icons.shield_rounded,
            size: 42,
            color: Colors.white,
          ),
        ),

        const Icon(
          Icons.check_rounded,
          size: 21,
          color: Color(0xFF57489E),
        ),
      ],
    );
  }
}

// ================================================================
// SAFETY TIPS SCREEN
// ================================================================

class SafetyTipsScreen extends StatelessWidget {
  const SafetyTipsScreen({super.key});

  static const Color purple = Color(0xFF57489E);
  static const Color darkPurple = Color(0xFF49378F);
  static const Color background = Color(0xFFFAF8FF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // HEADER — UNCHANGED

            SliverToBoxAdapter(
              child: ClipPath(
                clipper: _SafetyHeaderClipper(),
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF57489E),
                        Color(0xFF39276F),
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          12, 4, 16, 0,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () =>
                                  Navigator.pop(context),
                              icon: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: Colors.white,
                                size: 19,
                              ),
                            ),

                            const SizedBox(width: 5),

                            const Text(
                              'Safety Tips',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          20, 12, 14, 30,
                        ),
                        child: Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.center,
                          children: [
                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Stay Safe,\nStay Aware',
                                    style: TextStyle(
                                      fontSize: 27,
                                      height: 1.12,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                  ),

                                  SizedBox(height: 12),

                                  Text(
                                    'Useful tips and information to help you stay safe in every situation.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      height: 1.55,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 8),

                            const _SafetyHeaderIllustration(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // SECTION HEADING

            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(18, 22, 18, 13),
                child: Text(
                  'Your Everyday Safety Guide',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF302744),
                  ),
                ),
              ),
            ),

            // SAFETY TIPS CARDS

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const _SafetyTipCard(
                    title: 'Stay Aware of Surroundings',
                    description:
                        'Be alert and notice what is happening around you.',
                    background: Color(0xFFF0E9FF),
                    icon: Icons.remove_red_eye_rounded,
                    iconColor: Color(0xFF57489E),
                  ),

                  const _SafetyTipCard(
                    title: 'Avoid Isolated Places',
                    description:
                        'Choose well-lit and populated areas, especially at night.',
                    background: Color(0xFFFFEDF5),
                    icon: Icons.nightlight_round,
                    iconColor: Color(0xFFE65396),
                  ),

                  const _SafetyTipCard(
                    title: 'Keep Your Phone Charged',
                    description:
                        'Keep your phone charged and accessible in case of emergency.',
                    background: Color(0xFFE7F8F3),
                    icon: Icons.battery_charging_full_rounded,
                    iconColor: Color(0xFF159E86),
                  ),

                  const _SafetyTipCard(
                    title: 'Share Your Location',
                    description:
                        'Share your journey with trusted family members or friends.',
                    background: Color(0xFFF6EDFF),
                    icon: Icons.location_on_rounded,
                    iconColor: Color(0xFFFF608F),
                  ),

                  const _SafetyTipCard(
                    title: 'Plan Your Route',
                    description:
                        'Choose familiar, well-lit routes and avoid unknown shortcuts.',
                    background: Color(0xFFF0EAFF),
                    icon: Icons.alt_route_rounded,
                    iconColor: Color(0xFF7660C4),
                  ),

                  const _SafetyTipCard(
                    title: 'Keep Emergency Contacts',
                    description:
                        'Save trusted contacts so you can reach them quickly.',
                    background: Color(0xFFF4EDFF),
                    icon: Icons.contact_emergency_rounded,
                    iconColor: Color(0xFF57489E),
                  ),

                  const _SafetyTipCard(
                    title: 'Trust Your Instincts',
                    description:
                        'If something feels wrong, move to a safer place and seek help.',
                    background: Color(0xFFFFEDF5),
                    icon: Icons.favorite_rounded,
                    iconColor: Color(0xFFE15B96),
                  ),

                  const _SafetyTipCard(
                    title: 'Know Your SOS Options',
                    description:
                        'Learn how to activate SafeAura SOS and contact emergency services.',
                    background: Color(0xFFFFF0E7),
                    icon: Icons.sos_rounded,
                    iconColor: Color(0xFFE76C35),
                  ),
                ]),
              ),
            ),

            // REMEMBER CARD

            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(12, 6, 12, 24),
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFECE4FF),
                      Color(0xFFF2ECFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.white,
                    width: 1.5,
                  ),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _RememberIcon(),
                    SizedBox(width: 13),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Remember',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF49378F),
                            ),
                          ),

                          SizedBox(height: 7),

                          Text(
                            'Your safety matters. Stay confident, stay aware, and remember that help is always within reach.',
                            style: TextStyle(
                              fontSize: 11,
                              height: 1.55,
                              color: Color(0xFF77718F),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================================================================
// SAFETY HEADER ILLUSTRATION
// ================================================================

class _SafetyHeaderIllustration extends StatelessWidget {
  const _SafetyHeaderIllustration();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 96,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Icon(
        Icons.shield_rounded,
        size: 66,
        color: Colors.white,
      ),
    );
  }
}

// ================================================================
// SAFETY HEADER CURVE — UNCHANGED
// ================================================================

class _SafetyHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height - 20)
      ..quadraticBezierTo(
        size.width * 0.28,
        size.height + 2,
        size.width * 0.52,
        size.height - 12,
      )
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height - 27,
        size.width,
        size.height - 9,
      )
      ..lineTo(size.width, 0)
      ..close();

    return path;
  }

  @override
  bool shouldReclip(
    covariant CustomClipper<Path> oldClipper,
  ) {
    return false;
  }
}

// ================================================================
// SAFETY TIP CARD — MODERN ILLUSTRATED ICONS
// ================================================================

class _SafetyTipCard extends StatelessWidget {
  final String title;
  final String description;
  final Color background;
  final IconData icon;
  final Color iconColor;

  const _SafetyTipCard({
    required this.title,
    required this.description,
    required this.background,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 104),

      margin: const EdgeInsets.only(bottom: 11),

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 13,
      ),

      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: Colors.white,
          width: 1.3,
        ),
      ),

      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF302744),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.2,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF77718F),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            flex: 3,
            child: Center(
              child: SizedBox(
                width: 68,
                height: 68,
                child: _ModernSafetyIllustration(
                  title: title,
                  fallbackIcon: icon,
                  primaryColor: iconColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// MODERN SAFETY ILLUSTRATIONS
// ================================================================

class _ModernSafetyIllustration extends StatelessWidget {
  final String title;
  final IconData fallbackIcon;
  final Color primaryColor;

  const _ModernSafetyIllustration({
    required this.title,
    required this.fallbackIcon,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = _getAccentColor();

    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        // White rounded illustration background.
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.72),
            borderRadius: BorderRadius.circular(20),
          ),
        ),

        // Decorative pastel circle.
        Positioned(
          top: 5,
          right: 5,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.16),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // Decorative accent.
        Positioned(
          bottom: 6,
          left: 6,
          child: Container(
            width: 11,
            height: 11,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.18),
              shape: BoxShape.circle,
            ),
          ),
        ),

        _buildMainIcon(accentColor),

        if (title == 'Stay Aware of Surroundings' ||
            title == 'Share Your Location')
          Positioned(
            top: 6,
            left: 6,
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 12,
              color: accentColor,
            ),
          ),

        if (title == 'Trust Your Instincts' ||
            title == 'Keep Emergency Contacts')
          Positioned(
            top: 5,
            right: 5,
            child: Icon(
              Icons.favorite_rounded,
              size: 11,
              color: accentColor,
            ),
          ),
      ],
    );
  }

  Color _getAccentColor() {
    switch (title) {
      case 'Avoid Isolated Places':
        return const Color(0xFFE65396);

      case 'Keep Your Phone Charged':
        return const Color(0xFF159E86);

      case 'Share Your Location':
        return const Color(0xFFFF608F);

      case 'Plan Your Route':
        return const Color(0xFF7660C4);

      case 'Keep Emergency Contacts':
        return const Color(0xFF57489E);

      case 'Trust Your Instincts':
        return const Color(0xFFE15B96);

      case 'Know Your SOS Options':
        return const Color(0xFFE76C35);

      default:
        return primaryColor;
    }
  }

  Widget _buildMainIcon(Color accentColor) {
    switch (title) {
      // 1. STAY AWARE
      case 'Stay Aware of Surroundings':
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 42,
              height: 29,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            Icon(
              Icons.visibility_rounded,
              size: 36,
              color: accentColor,
            ),
            const Icon(
              Icons.circle,
              size: 9,
              color: Colors.white,
            ),
          ],
        );

      // 2. AVOID ISOLATED PLACES
      case 'Avoid Isolated Places':
        return Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.nightlight_round,
              size: 38,
              color: accentColor,
            ),
            Positioned(
              top: 8,
              right: 8,
              child: Icon(
                Icons.star_rounded,
                size: 13,
                color: Colors.pink.shade200,
              ),
            ),
          ],
        );

      // 3. KEEP PHONE CHARGED
      case 'Keep Your Phone Charged':
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 29,
              height: 39,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            Icon(
              Icons.battery_charging_full_rounded,
              size: 36,
              color: accentColor,
            ),
          ],
        );

      // 4. SHARE LOCATION
      case 'Share Your Location':
        return Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              bottom: 10,
              child: Container(
                width: 37,
                height: 13,
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            Icon(
              Icons.location_on_rounded,
              size: 38,
              color: accentColor,
            ),
            const Positioned(
              top: 22,
              child: Icon(
                Icons.circle,
                size: 8,
                color: Colors.white,
              ),
            ),
          ],
        );

      // 5. PLAN YOUR ROUTE
      case 'Plan Your Route':
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 42,
              height: 34,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.10),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            Icon(
              Icons.alt_route_rounded,
              size: 36,
              color: accentColor,
            ),
            Positioned(
              top: 7,
              right: 7,
              child: Icon(
                Icons.place_rounded,
                size: 14,
                color: Colors.pink.shade300,
              ),
            ),
          ],
        );

      // 6. EMERGENCY CONTACTS
      case 'Keep Emergency Contacts':
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 42,
              height: 32,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.10),
                borderRadius: BorderRadius.circular(11),
              ),
            ),
            Icon(
              Icons.groups_rounded,
              size: 37,
              color: accentColor,
            ),
            Positioned(
              top: 5,
              right: 4,
              child: Container(
                width: 17,
                height: 17,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accentColor.withOpacity(0.2),
                  ),
                ),
                child: Icon(
                  Icons.favorite_rounded,
                  size: 10,
                  color: Colors.pink.shade300,
                ),
              ),
            ),
          ],
        );

      // 7. TRUST YOUR INSTINCTS
      case 'Trust Your Instincts':
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
            ),
            Icon(
              Icons.favorite_rounded,
              size: 36,
              color: accentColor,
            ),
            const Icon(
              Icons.favorite_rounded,
              size: 15,
              color: Colors.white,
            ),
          ],
        );

      // 8. SOS OPTIONS
      case 'Know Your SOS Options':
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
            ),
            Icon(
              Icons.shield_rounded,
              size: 38,
              color: accentColor,
            ),
            const Text(
              'SOS',
              style: TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        );

      default:
        return Icon(
          fallbackIcon,
          size: 36,
          color: accentColor,
        );
    }
  }
}

// ================================================================
// REMEMBER ICON
// ================================================================

class _RememberIcon extends StatelessWidget {
  const _RememberIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 47,
      height: 47,
      decoration: BoxDecoration(
        color: const Color(0xFF57489E),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Icon(
        Icons.verified_user_rounded,
        color: Colors.white,
        size: 28,
      ),
    );
  }
}