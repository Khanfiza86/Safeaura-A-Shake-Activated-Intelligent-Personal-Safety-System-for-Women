import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../theme/app_theme.dart';
import '../../services/app_provider.dart';
import '../../routes/app_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _obscure = true;
  bool _obscureConfirm = true;
  bool _loading = false;
  bool _agreedToTerms = false;

  // ============================================================
  // REGISTER
  // ============================================================

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please agree to Terms & Privacy Policy',
          ),
        ),
      );
      return;
    }

    setState(() => _loading = true);

    final auth = context.read<AuthProvider>();

    final ok = await auth.register(
      name: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );

    if (!mounted) return;

    setState(() => _loading = false);

    if (ok) {
      // Existing routing - unchanged
      context.go(AppRoutes.home);
    }
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();

    super.dispose();
  }

  // ============================================================
  // LABEL
  // ============================================================

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 2,
        bottom: 8,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF171C45),
        ),
      ),
    );
  }

  // ============================================================
  // CUSTOM INPUT FIELD
  // ============================================================

  Widget _inputField({
    required String hint,
    required TextEditingController controller,
    required IconData prefixIcon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,

      // Purple cursor
      cursorColor: const Color(0xFF57489E),

      style: const TextStyle(
        fontSize: 14,
        color: Color(0xFF171C45),
        fontWeight: FontWeight.w500,
      ),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(
          fontSize: 14,
          color: Color(0xFF777D9A),
          fontWeight: FontWeight.w400,
        ),

        prefixIcon: Icon(
          prefixIcon,
          size: 20,
          color: Color(0xFF777D9A),
        ),

        suffixIcon: suffixIcon,

        filled: true,
        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 17,
        ),

        // Normal border
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFFE5E5EF),
            width: 1.2,
          ),
        ),

        // Purple focused border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: Color(0xFF57489E),
            width: 1.5,
          ),
        ),

        // Error border
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: AppColors.emergency,
            width: 1.2,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(
            color: AppColors.emergency,
            width: 1.5,
          ),
        ),

        errorStyle: const TextStyle(
          fontSize: 11,
          color: AppColors.emergency,
        ),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ==========================================================
      // PURE WHITE BACKGROUND
      // ==========================================================

      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          padding: const EdgeInsets.fromLTRB(
            22,
            8,
            22,
            25,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ==================================================
                // BACK BUTTON
                // ==================================================

                SizedBox(
                  height: 45,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 40,
                      ),

                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 22,
                        color: Color(0xFF171C45),
                      ),

                      // Existing routing - unchanged
                      onPressed: () => context.pop(),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // ==================================================
                // TITLE
                // ==================================================

                const Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF171C45),
                    letterSpacing: -0.4,
                  ),
                ),

                const SizedBox(height: 7),

                const Text(
                  'Sign up to get started',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF777D9A),
                  ),
                ),

                const SizedBox(height: 32),

                // ==================================================
                // FULL NAME
                // ==================================================

                _fieldLabel('Full Name'),

                _inputField(
                  hint: 'Full Name',
                  controller: _nameCtrl,
                  prefixIcon: Icons.person_outline_rounded,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Enter your name';
                    }

                    if (v.trim().length < 2) {
                      return 'Name too short';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 17),

                // ==================================================
                // EMAIL
                // ==================================================

                _fieldLabel('Email'),

                _inputField(
                  hint: 'Email',
                  controller: _emailCtrl,
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Enter email';
                    }

                    if (!RegExp(
                      r'^[\w.-]+@[\w-]+\.\w+$',
                    ).hasMatch(v.trim())) {
                      return 'Enter a valid email';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 17),

                // ==================================================
                // PHONE NUMBER
                // ==================================================

                _fieldLabel('Phone Number'),

                _inputField(
                  hint: 'Phone Number',
                  controller: _phoneCtrl,
                  prefixIcon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Enter phone number';
                    }

                    final digits = v.replaceAll(
                      RegExp(r'[^0-9]'),
                      '',
                    );

                    if (digits.length < 10) {
                      return 'Enter valid phone number';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 17),

                // ==================================================
                // PASSWORD
                // ==================================================

                _fieldLabel('Password'),

                _inputField(
                  hint: 'Password',
                  controller: _passwordCtrl,
                  prefixIcon: Icons.lock_outline_rounded,
                  obscureText: _obscure,

                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 21,

                      // Purple
                      color: const Color(0xFF777D9A),
                    ),

                    onPressed: () {
                      setState(() {
                        _obscure = !_obscure;
                      });
                    },
                  ),

                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Enter password';
                    }

                    if (v.length < 8) {
                      return 'Password must be at least 8 characters';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 17),

                // ==================================================
                // CONFIRM PASSWORD
                // ==================================================

                _fieldLabel('Confirm Password'),

                _inputField(
                  hint: 'Confirm Password',
                  controller: _confirmCtrl,
                  prefixIcon: Icons.lock_outline_rounded,
                  obscureText: _obscureConfirm,

                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirm
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 21,
                      color: const Color(0xFF777D9A),
                    ),

                    onPressed: () {
                      setState(() {
                        _obscureConfirm =
                            !_obscureConfirm;
                      });
                    },
                  ),

                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Confirm your password';
                    }

                    if (v != _passwordCtrl.text) {
                      return 'Passwords do not match';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 22),

                // ==================================================
                // TERMS & CONDITIONS
                // ==================================================

                GestureDetector(
                  onTap: () {
                    setState(() {
                      _agreedToTerms =
                          !_agreedToTerms;
                    });
                  },

                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      // ------------------------------------------------
                      // CHECKBOX
                      // ------------------------------------------------

                      AnimatedContainer(
                        duration: const Duration(
                          milliseconds: 180,
                        ),

                        width: 21,
                        height: 21,

                        decoration: BoxDecoration(
                          color: _agreedToTerms
                              ? const Color(0xFF57489E)
                              : Colors.white,

                          borderRadius:
                              BorderRadius.circular(4),

                          border: Border.all(
                            color: _agreedToTerms
                                ? const Color(0xFF57489E)
                                : const Color(0xFF9DA2B8),

                            width: 1.5,
                          ),
                        ),

                        child: _agreedToTerms
                            ? const Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.white,
                              )
                            : null,
                      ),

                      const SizedBox(width: 11),

                      // ------------------------------------------------
                      // TERMS TEXT
                      // ------------------------------------------------

                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              const TextSpan(
                                text: 'I agree to the Terms & Conditions\nand Privacy Policy',

                                style: TextStyle(
                                  fontSize: 13,
                                  height: 1.45,

                                  // Purple
                                  color: Color(0xFF57489E),

                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 29),

                // ==================================================
                // SIGN UP BUTTON
                // ==================================================

                SizedBox(
                  width: double.infinity,
                  height: 56,

                  child: ElevatedButton(
                    onPressed:
                        _loading ? null : _register,

                    style: ElevatedButton.styleFrom(
                      // Purple
                      backgroundColor:
                          const Color(0xFF57489E),

                      disabledBackgroundColor:
                          const Color(0xFF57489E),

                      foregroundColor: Colors.white,

                      elevation: 0,

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(14),
                      ),
                    ),

                    child: _loading
                        ? const SizedBox(
                            width: 22,
                            height: 22,

                            child:
                                CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight:
                                  FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 30),

                // ==================================================
                // LOGIN
                // ==================================================

                Center(
                  child: GestureDetector(
                    onTap: () {
                      // Existing routing - unchanged
                      context.pop();
                    },

                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'Already have an account?  ',

                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF777D9A),
                              fontWeight:
                                  FontWeight.w400,
                            ),
                          ),

                          TextSpan(
                            text: 'Login',

                            style: TextStyle(
                              fontSize: 14,

                              // Purple
                              color: Color(0xFF57489E),

                              fontWeight:
                                  FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}