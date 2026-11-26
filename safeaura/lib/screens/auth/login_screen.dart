import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../services/app_provider.dart';
import '../../routes/app_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  // Empty fields - no predefined values
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _obscure = true;
  bool _loading = false;

  // ============================================================
  // LOGIN
  // ============================================================

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final auth = context.read<AuthProvider>();

    final ok = await auth.login(
      _phoneCtrl.text.trim(),
      _passwordCtrl.text,
    );

    if (!mounted) return;

    setState(() => _loading = false);

    if (ok) {
      // Existing routing - unchanged
      context.go(AppRoutes.home);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid credentials. Try again.'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  // ============================================================
  // SCREEN
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Container(
          // ========================================================
          // FULL SCREEN WHITE AREA
          // ========================================================

          width: double.infinity,
          height: double.infinity,

          decoration: const BoxDecoration(
            color: Colors.white,
          ),

          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),

            padding: const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 22,
            ),

            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height - 44,
              ),

              child: Form(
                key: _formKey,

                child: Column(
                  // ==================================================
                  // CENTER CONTENT VERTICALLY
                  // ==================================================

                  mainAxisAlignment: MainAxisAlignment.center,

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    // ==================================================
                    // TOP SPACE
                    // ==================================================

                    const SizedBox(height: 35),

                    // ==================================================
                    // WELCOME
                    // ==================================================

                    const Text(
                      'Welcome 👋',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF171C45),
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 9),

                    const Text(
                      'Login to continue to SafeAura',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF6F7595),
                      ),
                    ),

                    const SizedBox(height: 42),

                    // ==================================================
                    // PHONE NUMBER
                    // ==================================================

                    const Text(
                      'Phone Number',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF4D5375),
                      ),
                    ),

                    const SizedBox(height: 8),

                    _LoginTextField(
                      controller: _phoneCtrl,
                      hintText: 'Number',
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,

                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return 'Enter phone number';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 26),

                    // ==================================================
                    // PASSWORD
                    // ==================================================

                    const Text(
                      'Password',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF4D5375),
                      ),
                    ),

                    const SizedBox(height: 8),

                    _LoginTextField(
                      controller: _passwordCtrl,
                      hintText: 'Password',
                      prefixIcon:
                          Icons.lock_outline_rounded,
                      obscureText: _obscure,

                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscure = !_obscure;
                          });
                        },

                        icon: Icon(
                          _obscure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 20,
                          color: const Color(0xFF777D9A),
                        ),
                      ),

                      validator: (value) {
                        if (value == null ||
                            value.isEmpty) {
                          return 'Enter password';
                        }

                        if (value.length < 6) {
                          return 'Minimum 6 characters';
                        }

                        return null;
                      },
                    ),

                    // ==================================================
                    // FORGOT PASSWORD
                    // ==================================================

                    Align(
                      alignment: Alignment.centerRight,

                      child: TextButton(
                        onPressed: () {},

                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.only(
                            top: 14,
                            bottom: 4,
                          ),
                        ),

                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF51469A),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 27),

                    // ==================================================
                    // LOGIN BUTTON
                    // ==================================================

                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(
                        onPressed:
                            _loading ? null : _login,

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF57489E),

                          disabledBackgroundColor:
                              const Color(0xFF57489E),

                          foregroundColor:
                              Colors.white,

                          elevation: 0,

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(13),
                          ),
                        ),

                        child: _loading
                            ? const SizedBox(
                                width: 22,
                                height: 22,

                                child:
                                    CircularProgressIndicator(
                                  strokeWidth: 2.5,

                                  valueColor:
                                      AlwaysStoppedAnimation<
                                          Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 38),

                    // ==================================================
                    // OR CONTINUE WITH
                    // ==================================================

                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1,
                            color:
                                const Color(0xFFE7E7EF),
                          ),
                        ),

                        const Padding(
                          padding:
                              EdgeInsets.symmetric(
                            horizontal: 14,
                          ),

                          child: Text(
                            'or continue with',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.w500,
                              color:
                                  Color(0xFF8A8EA5),
                            ),
                          ),
                        ),

                        Expanded(
                          child: Container(
                            height: 1,
                            color:
                                const Color(0xFFE7E7EF),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 26),

                    // ==================================================
                    // GOOGLE BUTTON
                    // ==================================================

                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: OutlinedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Google Sign-In would open here',
                              ),
                            ),
                          );
                        },

                        style:
                            OutlinedButton.styleFrom(
                          backgroundColor:
                              Colors.white,

                          foregroundColor:
                              const Color(0xFF30344F),

                          elevation: 0,

                          side:
                              const BorderSide(
                            color:
                                Color(0xFFE5E5EF),
                            width: 1.2,
                          ),

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              13,
                            ),
                          ),
                        ),

                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,

                          children: [
                            const Text(
                              'G',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight:
                                    FontWeight.w700,
                                color:
                                    Color(0xFF4285F4),
                              ),
                            ),

                            const SizedBox(width: 12),

                            const Text(
                              'Continue with Google',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight:
                                    FontWeight.w600,
                                color:
                                    Color(0xFF30344F),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 45),

                    // ==================================================
                    // SIGN UP
                    // ==================================================

                    Center(
                      child: GestureDetector(
                        onTap: () {
                          // Existing routing - unchanged
                          context.push(
                            AppRoutes.register,
                          );
                        },

                        child: RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    "Don't have an account? ",

                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight:
                                      FontWeight.w400,
                                  color:
                                      Color(0xFF777C98),
                                ),
                              ),

                              TextSpan(
                                text: 'Sign Up',

                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight:
                                      FontWeight.w700,
                                  color:
                                      Color(0xFF51469A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ================================================================
// LOGIN TEXT FIELD
// ================================================================

class _LoginTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _LoginTextField({
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,

      obscureText: obscureText,

      keyboardType: keyboardType,

      validator: validator,

      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF30344F),
      ),

      cursorColor: const Color(0xFF57489E),

      decoration: InputDecoration(
        hintText: hintText,

        hintStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xFFB0B3C5),
        ),

        prefixIcon: Icon(
          prefixIcon,
          size: 20,
          color: const Color(0xFF9DA2B8),
        ),

        suffixIcon: suffixIcon,

        filled: true,

        fillColor: Colors.white,

        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(13),

          borderSide: const BorderSide(
            color: Color(0xFFE5E5EF),
            width: 1.2,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(13),

          borderSide: const BorderSide(
            color: Color(0xFFE5E5EF),
            width: 1.2,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(13),

          borderSide: const BorderSide(
            color: Color(0xFF57489E),
            width: 1.3,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(13),

          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1.2,
          ),
        ),

        focusedErrorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(13),

          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1.3,
          ),
        ),
      ),
    );
  }
}