import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../services/app_provider.dart';
import '../../routes/app_router.dart';
import '../../widgets/app_widgets.dart';
import '../Help_Support/HelpSupportScreen.dart';
import 'policy_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isEditing = false;

  late TextEditingController _nameCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _emailCtrl;

  static const Color profilePurple = Color(0xFF57489E);

  @override
  void initState() {
    super.initState();

    final user = context.read<AuthProvider>().user;

    _nameCtrl = TextEditingController(text: user?.name ?? '');
    _phoneCtrl = TextEditingController(text: user?.phone ?? '');
    _emailCtrl = TextEditingController(text: user?.email ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  // ============================================================
  // SAVE PROFILE CHANGES
  // ============================================================

  void _saveChanges() {
    final auth = context.read<AuthProvider>();

    final updated = auth.user!.copyWith(
      name: _nameCtrl.text,
      phone: _phoneCtrl.text,
      email: _emailCtrl.text,
    );

    auth.updateUser(updated);

    setState(() {
      _isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile updated successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  // ============================================================
  // BUILD PROFILE SCREEN
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    final name = user?.name ?? '';

    final initials = name.trim().isNotEmpty
        ? name
            .trim()
            .split(' ')
            .where((e) => e.isNotEmpty)
            .take(2)
            .map((e) => e[0])
            .join()
            .toUpperCase()
        : 'PS';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // ==================================================
              // TOP PROFILE SECTION
              // ==================================================

              SizedBox(
                height: 300,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // PURPLE HEADER

                    Container(
                      width: double.infinity,
                      height: 125,
                      decoration: const BoxDecoration(
                        color: profilePurple,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          24,
                          10,
                          18,
                          0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: TextButton(
                                onPressed: () {
                                  if (_isEditing) {
                                    _saveChanges();
                                  } else {
                                    setState(() {
                                      _isEditing = true;
                                    });
                                  }
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _isEditing
                                          ? Icons.check_rounded
                                          : Icons.edit_outlined,
                                      size: 20,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      _isEditing ? 'Save' : 'Edit',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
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

                    // WHITE PROFILE AREA

                    Positioned(
                      top: 105,
                      left: 0,
                      right: 0,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(
                          top: 52,
                          left: 20,
                          right: 20,
                          bottom: 10,
                        ),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(24),
                            topRight: Radius.circular(24),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // NAME

                            Text(
                              name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 3),

                            // EMAIL

                            Text(
                              user?.email ?? '',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 10,
                              ),
                            ),

                            const SizedBox(height: 2),

                            // PHONE

                            Text(
                              user?.phone ?? '',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 10,
                              ),
                            ),

                            // VERIFIED ACCOUNT

                            if (user?.isVerified == true) ...[
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.success.withOpacity(0.07),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: AppColors.success.withOpacity(0.30),
                                  ),
                                ),
                                child: const Text(
                                  '✓ Verified Account',
                                  style: TextStyle(
                                    color: AppColors.success,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],

                            const SizedBox(height: 11),

                            // PROFILE STATISTICS

                            SizedBox(
                              height: 62,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _SimpleStat(
                                      value: '25',
                                      label: 'Days Safe',
                                      icon: Icons.shield_rounded,
                                      color: AppColors.success,
                                    ),
                                  ),

                                  const _StatDivider(),

                                  Expanded(
                                    child: _SimpleStat(
                                      value:
                                          '${context.watch<ContactsProvider>().contacts.length}',
                                      label: 'Contacts',
                                      icon: Icons.people_alt_rounded,
                                      color: profilePurple,
                                    ),
                                  ),

                                  const _StatDivider(),

                                  Expanded(
                                    child: _SimpleStat(
                                      value: '5',
                                      label: 'Alerts',
                                      icon: Icons.notifications_rounded,
                                      color: const Color(0xFFFFA000),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // PROFILE AVATAR

                    Positioned(
                      top: 67,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          width: 90,
                          height: 90,
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: AppAvatar(
                            initials: initials,
                            color: profilePurple,
                            size: 82,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 2),

              // ==================================================
              // PROFILE DETAILS AND MENU
              // ==================================================

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      // EDIT MODE

                      if (_isEditing) ...[
                        const SizedBox(height: 4),

                        AppTextField(
                          label: 'Full Name',
                          controller: _nameCtrl,
                          prefixIcon: const Icon(
                            Icons.person_outline_rounded,
                            size: 20,
                            color: profilePurple,
                          ),
                        ),

                        const SizedBox(height: 12),

                        AppTextField(
                          label: 'Phone Number',
                          controller: _phoneCtrl,
                          keyboardType: TextInputType.phone,
                          prefixIcon: const Icon(
                            Icons.phone_rounded,
                            size: 20,
                            color: profilePurple,
                          ),
                        ),

                        const SizedBox(height: 12),

                        AppTextField(
                          label: 'Email',
                          controller: _emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: const Icon(
                            Icons.email_outlined,
                            size: 20,
                            color: profilePurple,
                          ),
                        ),

                        const SizedBox(height: 15),

                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: _saveChanges,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: profilePurple,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Save Changes',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 3),

                        TextButton(
                          onPressed: () {
                            setState(() {
                              _isEditing = false;
                            });
                          },
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),

                        const Divider(
                          height: 1,
                          color: AppColors.divider,
                        ),
                      ]

                      // NORMAL PROFILE MODE

                      else ...[
                        _InfoItem(
                          icon: Icons.person_outline_rounded,
                          label: 'Full Name',
                          value: user?.name ?? '',
                        ),

                        const Divider(
                          height: 1,
                          color: AppColors.divider,
                        ),

                        _InfoItem(
                          icon: Icons.phone_outlined,
                          label: 'Phone',
                          value: user?.phone ?? '',
                        ),

                        const Divider(
                          height: 1,
                          color: AppColors.divider,
                        ),

                        _InfoItem(
                          icon: Icons.email_outlined,
                          label: 'Email',
                          value: user?.email ?? '',
                        ),

                        const Divider(
                          height: 1,
                          color: AppColors.divider,
                        ),
                      ],

                      // ==================================================
                      // EMERGENCY CONTACTS
                      // ==================================================

                      _MenuRow(
                        icon: Icons.contacts_rounded,
                        label: 'Emergency Contacts',
                        subtitle:
                            '${context.watch<ContactsProvider>().contacts.length} '
                            '${context.watch<ContactsProvider>().contacts.length == 1 ? 'contact' : 'contacts'} added',
                        onTap: () {
                          context.push(AppRoutes.contacts);
                        },
                      ),

                      const Divider(
                        height: 1,
                        indent: 51,
                        color: AppColors.divider,
                      ),

                      // ==================================================
                      // SETTINGS
                      // ==================================================

                      _MenuRow(
                        icon: Icons.settings_outlined,
                        label: 'Settings',
                        subtitle: 'Safety preferences',
                        onTap: () {
                          context.push(AppRoutes.settings);
                        },
                      ),

                      const Divider(
                        height: 1,
                        indent: 51,
                        color: AppColors.divider,
                      ),

                      // ==================================================
                      // HELP AND SUPPORT
                      // ==================================================

                      _MenuRow(
                        icon: Icons.help_outline_rounded,
                        label: 'Help & Support',
                        subtitle: 'FAQs and contact',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HelpSupportScreen(),
                            ),
                          );
                        },
                      ),

                      const Divider(
                        height: 1,
                        indent: 51,
                        color: AppColors.divider,
                      ),

                      // ==================================================
                      // PRIVACY POLICY
                      // ==================================================

                      _MenuRow(
                        icon: Icons.privacy_tip_outlined,
                        label: 'Privacy Policy',
                        subtitle: 'How we protect your data',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PolicyScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // ==================================================
              // SIGN OUT
              // ==================================================

              const SizedBox(height: 8),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: InkWell(
                  onTap: () {
                    context.read<AuthProvider>().logout();
                    context.go(AppRoutes.login);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: AppColors.emergency.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.logout_rounded,
                            color: AppColors.emergency,
                            size: 19,
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Expanded(
                          child: Text(
                            'Sign Out',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.emergency,
                            ),
                          ),
                        ),

                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 12,
                          color: AppColors.emergency,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // APP VERSION

              const Text(
                'SafeAura v1.0.0 • Made with 💜',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textHint,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SIMPLE STAT
// ============================================================================

class _SimpleStat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  const _SimpleStat({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 17,
          color: color,
        ),

        const SizedBox(height: 3),

        Text(
          value,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),

        const SizedBox(height: 1),

        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// STAT DIVIDER
// ============================================================================

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 42,
      color: AppColors.divider,
    );
  }
}

// ============================================================================
// PROFILE INFORMATION ITEM
// ============================================================================

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 2,
        vertical: 8,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF57489E).withOpacity(0.07),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 17,
              color: const Color(0xFF57489E),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// MENU ROW - INCREASED SIZE
// ============================================================================

class _MenuRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuRow({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 2,
          vertical: 12,
        ),
        child: Row(
          children: [
            // MENU ICON

            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFF57489E).withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 21,
                color: const Color(0xFF57489E),
              ),
            ),

            const SizedBox(width: 12),

            // MENU TITLE AND SUBTITLE

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF777777),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // RIGHT ARROW

            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Color(0xFF9E9EAD),
            ),
          ],
        ),
      ),
    );
  }
}