// ignore_for_file: unused_field
// ignore_for_file: file_names
import 'package:flutter/material.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  static const Color purple = Color(0xFF57489E);
  static const Color purpleLight = Color(0xFF7654D9);

  static const Color textPrimary = Color(0xFF17134F);
  static const Color textSecondary = Color(0xFF716C9B);

  final List<Map<String, String>> faqs = [
    {
      'question':
          'How does the SOS button work?',
      'answer':
          'When you trigger SOS, SafeAura sends an emergency alert and your current live location to your saved emergency contacts.',
    },
    {
      'question':
          'How can I trigger an SOS?',
      'answer':
          'You can trigger SOS from the SOS button available on the Home screen.',
    },
    {
      'question':
          'How do I add emergency contacts?',
      'answer':
          'Open Emergency Contacts from your Profile or Home screen and add the people you want to receive emergency alerts.',
    },
    {
      'question':
          'What happens after SOS is triggered?',
      'answer':
          'SafeAura sends an emergency alert along with your current live location to your saved emergency contacts.',
    },
    {
      'question':
          'Can I cancel an SOS alert?',
      'answer':
          'If the SOS process provides a cancellation option, use it before the emergency alert is completed.',
    },
    {
      'question':
          'Why does SafeAura need location permission?',
      'answer':
          'Location permission is required so SafeAura can share your current location with your emergency contacts during an emergency.',
    },
    {
      'question':
          'Why are notifications required?',
      'answer':
          'Notifications allow SafeAura to provide important safety alerts and updates to you.',
    },
    {
      'question':
          'Can I edit or remove an emergency contact?',
      'answer':
          'Yes. Open Emergency Contacts to manage the contacts you have saved.',
    },
    {
      'question':
          'Is my personal information safe?',
      'answer':
          'SafeAura uses Firebase services to manage user and emergency contact information. Only add trusted emergency contacts to your account.',
    },
    {
      'question':
          'What should I do if SOS is not working?',
      'answer':
          'Check that location and notification permissions are enabled, your emergency contacts are added, and your device has an active internet connection.',
    },
  ];

  int? expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          child: Column(
            children: [
              // ============================================================
              // SIMPLE HEADER
              // ============================================================

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  8,
                  8,
                  16,
                  10,
                ),

                child: Row(
                  children: [
                    // ======================================================
                    // BACK BUTTON
                    // ======================================================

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

                    // ======================================================
                    // TITLE
                    // ======================================================

                    const Expanded(
                      child: Text(
                        'Frequently Asked Questions',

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
                    'Find answers to common questions',

                    style: TextStyle(
                      color: textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),

              // ============================================================
              // FAQ CONTENT
              // ============================================================

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  18,
                  16,
                  25,
                ),

                child: Column(
                  children: [
                    // ======================================================
                    // FAQ CARDS
                    // ======================================================

                    ...List.generate(
                      faqs.length,
                      (index) {
                        final faq = faqs[index];

                        final isExpanded =
                            expandedIndex == index;

                        return _FaqCard(
                          number: index + 1,

                          question:
                              faq['question']!,

                          answer:
                              faq['answer']!,

                          isExpanded:
                              isExpanded,

                          onTap: () {
                            setState(() {
                              expandedIndex =
                                  isExpanded
                                      ? null
                                      : index;
                            });
                          },
                        );
                      },
                    ),

                    const SizedBox(height: 5),

                    // ======================================================
                    // CONTACT SUPPORT
                    // ======================================================

                    Container(
                      width: double.infinity,

                      padding:
                          const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color:
                            const Color(0xFFF0ECFF),

                        borderRadius:
                            BorderRadius.circular(22),
                      ),

                      child: Column(
                        children: [
                          Container(
                            width: 58,
                            height: 58,

                            decoration:
                                const BoxDecoration(
                              color:
                                  Color(0xFFE1D7FF),

                              shape:
                                  BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.headset_mic_rounded,

                              color: purple,
                              size: 30,
                            ),
                          ),

                          const SizedBox(
                            height: 10,
                          ),

                          const Text(
                            'Still have questions?',

                            style: TextStyle(
                              color: textPrimary,
                              fontSize: 17,
                              fontWeight:
                                  FontWeight.w700,
                            ),
                          ),

                          const SizedBox(
                            height: 4,
                          ),

                          const Text(
                            'Contact our support team',

                            style: TextStyle(
                              color:
                                  textSecondary,
                              fontSize: 12.5,
                            ),
                          ),

                          const SizedBox(
                            height: 15,
                          ),

                          SizedBox(
                            width: 215,
                            height: 46,

                            child:
                                ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger
                                    .of(context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Support contact option selected.',
                                    ),
                                  ),
                                );
                              },

                              style:
                                  ElevatedButton
                                      .styleFrom(
                                backgroundColor:
                                    purple,

                                foregroundColor:
                                    Colors.white,

                                elevation: 0,

                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                    14,
                                  ),
                                ),
                              ),

                              child: const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .center,

                                children: [
                                  Text(
                                    'Contact Support',

                                    style:
                                        TextStyle(
                                      fontSize:
                                          13.5,
                                      fontWeight:
                                          FontWeight
                                              .w600,
                                    ),
                                  ),

                                  SizedBox(
                                    width: 8,
                                  ),

                                  Icon(
                                    Icons
                                        .arrow_forward_rounded,
                                    size: 18,
                                  ),
                                ],
                              ),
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
}

// ============================================================================
// FAQ CARD
// ============================================================================

class _FaqCard extends StatelessWidget {
  final int number;
  final String question;
  final String answer;
  final bool isExpanded;
  final VoidCallback onTap;

  const _FaqCard({
    required this.number,
    required this.question,
    required this.answer,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration:
          const Duration(milliseconds: 200),

      margin:
          const EdgeInsets.only(bottom: 10),

      decoration: BoxDecoration(
        // ================================================================
        // LIGHT LAVENDER CARD
        // ================================================================

        color: const Color(0xFFF5F3FC),

        borderRadius:
            BorderRadius.circular(17),

        border: Border.all(
          color: const Color(0xFFE8E4F2),
        ),
      ),

      child: InkWell(
        onTap: onTap,

        borderRadius:
            BorderRadius.circular(17),

        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),

          child: Column(
            children: [
              // ==========================================================
              // QUESTION
              // ==========================================================

              Row(
                children: [
                  Expanded(
                    child: Text(
                      '$number. $question',

                      style: const TextStyle(
                        color: Color(0xFF17134F),

                        fontSize: 14.5,

                        fontWeight:
                            FontWeight.w700,

                        height: 1.3,
                      ),
                    ),
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  Icon(
                    isExpanded
                        ? Icons
                            .keyboard_arrow_up_rounded
                        : Icons
                            .keyboard_arrow_down_rounded,

                    color:
                        const Color(0xFF817AA8),

                    size: 25,
                  ),
                ],
              ),

              // ==========================================================
              // ANSWER
              // ==========================================================

              if (isExpanded) ...[
                const SizedBox(
                  height: 10,
                ),

                Container(
                  width: double.infinity,

                  padding:
                      const EdgeInsets.all(14),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(13),
                  ),

                  child: Text(
                    answer,

                    style: const TextStyle(
                      color:
                          Color(0xFF716C9B),

                      fontSize: 13,

                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}