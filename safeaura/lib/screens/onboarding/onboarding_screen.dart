// lib/screens/onboarding/onboarding_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../services/app_provider.dart';
import '../../routes/app_router.dart';


// ================================================================
// ONBOARDING SCREEN
// ================================================================

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}


// ================================================================
// ONBOARDING STATE
// ================================================================

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int _currentPage = 0;


  // ==============================================================
  // ONBOARDING DATA
  // ==============================================================

  final List<_OnboardingData> _pages = const [

    // ============================================================
    // PAGE 1
    // ============================================================

    _OnboardingData(
      title: 'Stay Protected',

      subtitle:
          'Smart features designed to\n'
          'keep you safe in every situation.',

      image:
          'assets/images/onboarding_protected.png',

      imageScale: 1.10,
    ),


    // ============================================================
    // PAGE 2
    // ============================================================

    _OnboardingData(
      title: 'Share Live Location',

      subtitle:
          'Share your live location with\n'
          'trusted contacts in real time.',

      image:
          'assets/images/onboarding_location.png',

      imageScale: 1.40,
    ),


    // ============================================================
    // PAGE 3
    // ============================================================

    _OnboardingData(
      title: 'One Tap SOS',

      subtitle:
          'Get immediate help with our\n'
          'quick SOS emergency system.',

      image:
          'assets/images/onboarding_sos.png',

      imageScale: 1.25,
    ),
  ];


  // ==============================================================
  // NEXT PAGE
  // ==============================================================

  void _nextPage() {

    if (_currentPage < _pages.length - 1) {

      _pageController.nextPage(
        duration: const Duration(
          milliseconds: 400,
        ),
        curve: Curves.easeInOutCubic,
      );

    } else {

      _finishOnboarding();
    }
  }


  // ==============================================================
  // FINISH ONBOARDING
  // ==============================================================

  void _finishOnboarding() {

    if (!mounted) return;

    context
        .read<AuthProvider>()
        .completeOnboarding();

    context.go(
      AppRoutes.login,
    );
  }


  // ==============================================================
  // DISPOSE
  // ==============================================================

  @override
  void dispose() {

    _pageController.dispose();

    super.dispose();
  }


  // ==============================================================
  // BUILD
  // ==============================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFFAF9FF),

      body: SafeArea(

        child: Column(
          children: [

            // ====================================================
            // SKIP BUTTON
            // ====================================================

            SizedBox(
              height: 58,

              child: Align(
                alignment:
                    Alignment.centerRight,

                child: Padding(
                  padding:
                      const EdgeInsets.only(
                    right: 20,
                  ),

                  child: TextButton(

                    onPressed:
                        _finishOnboarding,

                    style:
                        TextButton.styleFrom(

                      foregroundColor:
                          const Color(
                        0xFF514B73,
                      ),

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),

                      minimumSize:
                          Size.zero,

                      tapTargetSize:
                          MaterialTapTargetSize
                              .shrinkWrap,
                    ),

                    child: const Text(

                      'Skip',

                      style:
                          TextStyle(

                        // Bigger
                        fontSize: 16,

                        // Clearly bold
                        fontWeight:
                            FontWeight.w700,

                        color:
                            Color(
                          0xFF514B73,
                        ),

                        height: 1.2,
                      ),
                    ),
                  ),
                ),
              ),
            ),


            // ====================================================
            // PAGE VIEW
            // ====================================================

            Expanded(

              child:
                  PageView.builder(

                controller:
                    _pageController,

                itemCount:
                    _pages.length,

                onPageChanged:
                    (index) {

                  setState(() {

                    _currentPage =
                        index;
                  });
                },

                itemBuilder:
                    (context, index) {

                  return _OnboardingPage(
                    data:
                        _pages[index],
                  );
                },
              ),
            ),


            // ====================================================
            // BOTTOM SECTION
            // ====================================================

            Padding(

              padding:
                  const EdgeInsets.fromLTRB(
                16,
                0,
                16,
                20,
              ),

              child: Column(
                children: [

                  // =================================================
                  // DOTS
                  // =================================================

                  Row(

                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children:
                        List.generate(
                      _pages.length,

                      (index) {

                        final bool active =
                            index ==
                                _currentPage;

                        return AnimatedContainer(

                          duration:
                              const Duration(
                            milliseconds: 300,
                          ),

                          margin:
                              const EdgeInsets
                                  .symmetric(
                            horizontal: 3,
                          ),

                          width:
                              active
                                  ? 22
                                  : 7,

                          height: 6,

                          decoration:
                              BoxDecoration(

                            color:

                                active
                                    ? const Color(
                                        0xFF5B4BA5,
                                      )
                                    : const Color(
                                        0xFFE2DFF0,
                                      ),

                            borderRadius:
                                BorderRadius
                                    .circular(
                              20,
                            ),
                          ),
                        );
                      },
                    ),
                  ),


                  const SizedBox(
                    height: 20,
                  ),


                  // =================================================
                  // BUTTON
                  // =================================================

                  SizedBox(

                    width:
                        double.infinity,

                    height: 52,

                    child:
                        ElevatedButton(

                      onPressed:
                          _nextPage,

                      style:
                          ElevatedButton.styleFrom(

                        backgroundColor:
                            const Color(
                          0xFF5B4BA5,
                        ),

                        foregroundColor:
                            Colors.white,

                        elevation: 0,

                        shadowColor:
                            Colors.transparent,

                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius
                                  .circular(
                            9,
                          ),
                        ),
                      ),

                      child: Row(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: [

                          Text(

                            _currentPage ==
                                    _pages.length - 1
                                ? 'Get Started'
                                : 'Next',

                            style:
                                const TextStyle(

                              // Bigger button text
                              fontSize: 13,

                              // Clearly bold
                              fontWeight:
                                  FontWeight.w700,

                              color:
                                  Colors.white,

                              height: 1.2,
                            ),
                          ),

                          const SizedBox(
                            width: 7,
                          ),

                          const Icon(

                            Icons
                                .arrow_forward_rounded,

                            color:
                                Colors.white,

                            size: 17,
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
    );
  }
}


// ==================================================================
// ONBOARDING PAGE
// ==================================================================

class _OnboardingPage
    extends StatelessWidget {

  final _OnboardingData data;


  const _OnboardingPage({
    required this.data,
  });


  @override
  Widget build(
      BuildContext context) {

    return Padding(

      padding:
          const EdgeInsets.symmetric(
        horizontal: 20,
      ),

      child: Column(
        children: [

          // ========================================================
          // TITLE
          // ========================================================

          const SizedBox(
            height: 15,
          ),

          Text(

            data.title,

            textAlign:
                TextAlign.center,

            style:
                const TextStyle(

              // MUCH BIGGER
              fontSize: 25,

              // VERY CLEAR BOLD
              fontWeight:
                  FontWeight.w800,

              // Dark navy
              color:
                  Color(0xFF171738),

              height: 1.15,

              letterSpacing:
                  0.1,
            ),
          ),


          const SizedBox(
            height: 14,
          ),


          // ========================================================
          // SUBTITLE
          // ========================================================

          Text(

            data.subtitle,

            textAlign:
                TextAlign.center,

            style:
                const TextStyle(

              // Bigger than current
              fontSize: 16,

              // Slightly bold
              fontWeight:
                  FontWeight.w700,

              color:
                  Color(0xFF706A8A),

              height: 1.45,

              letterSpacing:
                  0.05,
            ),
          ),


          // ========================================================
          // IMAGE
          // ========================================================

          Expanded(

            child:
                Center(

              child:
                  Padding(

                padding:
                    const EdgeInsets.only(
                  top: 8,
                  bottom: 8,
                ),

                child:
                    Transform.scale(

                  scale:
                      data.imageScale,

                  child:
                      Image.asset(

                    data.image,

                    fit:
                        BoxFit.contain,

                    width:
                        double.infinity,

                    height:
                        MediaQuery.of(
                          context,
                        ).size.height *
                        0.47,

                    filterQuality:
                        FilterQuality.high,

                    errorBuilder:
                        (
                      context,
                      error,
                      stackTrace,
                    ) {

                      return const Column(

                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: [

                          Icon(

                            Icons
                                .image_not_supported_outlined,

                            size: 50,

                            color:
                                Color(
                              0xFFB8B1CF,
                            ),
                          ),

                          SizedBox(
                            height: 8,
                          ),

                          Text(

                            'Image not found',

                            style:
                                TextStyle(

                              fontSize: 12,

                              color:
                                  Color(
                                0xFF817C99,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// ==================================================================
// DATA MODEL
// ==================================================================

class _OnboardingData {

  final String title;

  final String subtitle;

  final String image;

  final double imageScale;


  const _OnboardingData({

    required this.title,

    required this.subtitle,

    required this.image,

    this.imageScale = 1.0,
  });
}