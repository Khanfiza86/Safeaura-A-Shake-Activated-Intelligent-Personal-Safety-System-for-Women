import 'package:flutter/material.dart';

class PolicyScreen extends StatelessWidget {
  const PolicyScreen({super.key});

  static const Color purple = Color(0xFF57489E);
  static const Color textColor = Color(0xFF292940);
  static const Color subtitleColor = Color(0xFF77778F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // =====================================================
            // TOP BAR
            // =====================================================

            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 20, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: Color(0xFF17172F),
                      size: 29,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF17172F),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // =====================================================
            // SCROLLABLE POLICY CONTENT
            // =====================================================

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(28, 28, 28, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // =================================================
                    // INTRODUCTION HEADER
                    // =================================================

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 76,
                          height: 76,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0ECFF),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.shield_outlined,
                            color: purple,
                            size: 49,
                          ),
                        ),
                        const SizedBox(width: 18),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Your Privacy Matters',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF17172F),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'SafeAura · Privacy Policy',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: subtitleColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 1. YOUR PRIVACY MATTERS
                    // =================================================

                    const _PolicyParagraph(
                      text:
                          'Your privacy and safety are important to us. '
                          'SafeAura is designed to help users manage their '
                          'personal safety through features such as emergency '
                          'contacts, safety alerts, location-based functionality, '
                          'and safety settings. This Privacy Policy explains '
                          'how information may be collected, used, stored, '
                          'and protected while using the SafeAura application. '
                          'Our goal is to help users understand how their '
                          'information may be handled when they interact '
                          'with the app’s features.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 2. INFORMATION WE COLLECT
                    // =================================================

                    const _PolicySection(
                      title: 'Information We Collect',
                      description:
                          'SafeAura may handle personal information that '
                          'users provide while creating or managing their '
                          'profiles. This information may include their name, '
                          'phone number, email address, and emergency contact '
                          'details. The app may also use information related '
                          'to the permissions users grant and the features '
                          'they choose to access. The information handled '
                          'depends on the application’s actual functionality '
                          'and the choices made by the user.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 3. LOCATION INFORMATION
                    // =================================================

                    const _PolicySection(
                      title: 'Location Information',
                      description:
                          'Location access may be required for certain '
                          'safety-related features of SafeAura. When location '
                          'permission is granted, the application may access '
                          'the device’s location for features that depend on '
                          'location information. Users can manage or revoke '
                          'location permissions through their device settings. '
                          'If location permission is disabled, some features '
                          'that depend on location may not function as '
                          'expected. Location usage should be limited to the '
                          'purposes supported by the application’s actual '
                          'implementation.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 4. HOW WE USE YOUR INFORMATION
                    // =================================================

                    const _PolicySection(
                      title: 'How We Use Your Information',
                      description:
                          'Information handled by SafeAura may be used to '
                          'provide and maintain the application’s functionality. '
                          'This may include managing user profile details, '
                          'supporting emergency contact features, enabling '
                          'location-related safety functions, displaying '
                          'alerts, and maintaining app security. Information '
                          'may also be used to troubleshoot technical issues '
                          'and improve the overall user experience. The '
                          'application should use information only for purposes '
                          'consistent with its actual features and applicable '
                          'requirements.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 5. EMERGENCY CONTACTS
                    // =================================================

                    const _PolicySection(
                      title: 'Emergency Contacts',
                      description:
                          'SafeAura provides functionality for users to '
                          'manage emergency contacts for personal safety '
                          'purposes. Users may enter details such as a '
                          'contact’s name, relationship, and phone number, '
                          'depending on the fields available in the '
                          'application. These details may support safety '
                          'features that involve emergency contacts. Users '
                          'should ensure that the information they provide '
                          'is accurate and that they have permission to share '
                          'another person’s contact details. How these details '
                          'are stored or used depends on the application’s '
                          'implementation.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 6. SAFETY ALERTS AND SOS FEATURES
                    // =================================================

                    const _PolicySection(
                      title: 'Safety Alerts and SOS Features',
                      description:
                          'SafeAura is designed to support personal safety '
                          'through its available alerts and emergency-related '
                          'features. Depending on the functionality implemented, '
                          'these features may use information provided by users, '
                          'device permissions, or location information. Users '
                          'should ensure that the permissions required by a '
                          'feature are enabled before relying on it. Although '
                          'the application aims to support users in safety-related '
                          'situations, it cannot guarantee immediate assistance '
                          'or uninterrupted operation in every circumstance.\n\n'
                          'SafeAura is not a replacement for emergency services. '
                          'In an emergency, users should contact the appropriate '
                          'local emergency service when necessary.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 7. DATA SECURITY
                    // =================================================

                    const _PolicySection(
                      title: 'Data Security',
                      description:
                          'Protecting personal information is an important '
                          'consideration when developing and maintaining '
                          'SafeAura. Reasonable measures should be taken to '
                          'protect information handled by the application '
                          'against unauthorized access, misuse, or loss. Users '
                          'are also encouraged to keep their devices secure, '
                          'use appropriate device-lock settings, and avoid '
                          'sharing sensitive information unnecessarily. '
                          'However, no electronic storage system or data '
                          'transmission method can be guaranteed to be '
                          'completely secure.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 8. SHARING OF INFORMATION
                    // =================================================

                    const _PolicySection(
                      title: 'Sharing of Information',
                      description:
                          'Personal information should be handled according '
                          'to the application’s functionality, the user’s '
                          'choices, and applicable legal requirements. Certain '
                          'features may involve sharing information with '
                          'emergency contacts or connected services if those '
                          'features are implemented. SafeAura should not share '
                          'information for purposes unrelated to its stated '
                          'functionality without an appropriate basis. The '
                          'actual information-sharing practices depend on the '
                          'services integrated into the application and how '
                          'its features operate.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 9. DATA STORAGE AND RETENTION
                    // =================================================

                    const _PolicySection(
                      title: 'Data Storage and Retention',
                      description:
                          'The way information is stored depends on how '
                          'SafeAura has been developed. Depending on the '
                          'implementation, information may be stored locally '
                          'on the device or processed through connected '
                          'databases or external services. Information should '
                          'be retained only for as long as necessary for the '
                          'relevant purposes or as required by applicable law. '
                          'Users who have questions about the storage or '
                          'retention of their information should contact the '
                          'application’s support team.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 10. YOUR PRIVACY CHOICES
                    // =================================================

                    const _PolicySection(
                      title: 'Your Privacy Choices',
                      description:
                          'SafeAura users can manage available profile '
                          'information and control device permissions through '
                          'the options provided by the application and the '
                          'device’s operating system. Users may review location '
                          'permissions and other requested permissions through '
                          'their device settings. Where supported, users can '
                          'update their profile information within the app. '
                          'Disabling a permission or changing certain settings '
                          'may affect features that depend on that permission.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 11. THIRD-PARTY SERVICES
                    // =================================================

                    const _PolicySection(
                      title: 'Third-Party Services',
                      description:
                          'Some applications use third-party services to '
                          'support features such as authentication, database '
                          'storage, maps, analytics, or notifications. If '
                          'SafeAura integrates any such services, those '
                          'services may process information according to '
                          'their own privacy policies and terms. Users should '
                          'review the relevant policies where applicable. '
                          'Only the third-party services actually used by '
                          'SafeAura should be identified in the final version '
                          'of this Privacy Policy.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 12. CHILDREN'S PRIVACY
                    // =================================================

                    const _PolicySection(
                      title: 'Children’s Privacy',
                      description:
                          'SafeAura should handle information relating to '
                          'children in accordance with applicable privacy '
                          'laws and requirements. The application should not '
                          'knowingly collect personal information from '
                          'children in a manner that violates applicable law. '
                          'If there are concerns about personal information '
                          'provided by a child, users should contact the '
                          'SafeAura support team so that the matter can be '
                          'reviewed appropriately.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 13. CHANGES TO THIS POLICY
                    // =================================================

                    const _PolicySection(
                      title: 'Changes to This Privacy Policy',
                      description:
                          'This Privacy Policy may be revised when SafeAura '
                          'introduces new features, changes its information-'
                          'handling practices, or needs to address updated '
                          'legal requirements. Any revised policy should be '
                          'made available to users through the application. '
                          'Users are encouraged to review the policy '
                          'periodically to remain informed about how '
                          'information may be handled.',
                    ),

                    const SizedBox(height: 32),

                    // =================================================
                    // 14. CONTACT US
                    // =================================================

                    const _PolicySection(
                      title: 'Contact Us',
                      description:
                          'If you have questions, concerns, or requests '
                          'regarding this Privacy Policy or the handling of '
                          'personal information, you can contact the SafeAura '
                          'support team through the Help & Support section of '
                          'the application. Please provide sufficient details '
                          'about your question so the support team can '
                          'understand the issue and respond appropriately.',
                    ),

                    const SizedBox(height: 10),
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

// =============================================================
// POLICY SECTION - BOLD PURPLE HEADING
// =============================================================

class _PolicySection extends StatelessWidget {
  final String title;
  final String description;

  const _PolicySection({
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: Color(0xFF57489E),
            height: 1.4,
          ),
        ),

        const SizedBox(height: 10),

        _PolicyParagraph(
          text: description,
        ),
      ],
    );
  }
}

// =============================================================
// POLICY PARAGRAPH
// =============================================================

class _PolicyParagraph extends StatelessWidget {
  final String text;

  const _PolicyParagraph({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.start,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Color(0xFF292940),
        height: 1.7,
      ),
    );
  }
}