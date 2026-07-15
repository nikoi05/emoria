import 'package:emoria_anki_like/config/routes/app_routes.dart';
import 'package:emoria_anki_like/config/theme/app_colors.dart';
import 'package:emoria_anki_like/features/auth/presentation/bloc/auth_bloc_bloc.dart';
import 'package:emoria_anki_like/features/auth/presentation/widgets/auth_notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Standalone register page — kept as a fallback deep-link target.
/// The primary sign-up path goes through [AuthModal] on the landing page.
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Autofocus on email — cursor lands here the moment the page opens
  final _emailFocus = FocusNode();

  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _emailFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    context.read<AuthBlocBloc>().add(
      AuthSignUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBlocBloc, AuthBlocState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          showAuthNotification(
            context,
            message: state.message,
            isError: true,
          );
        }

        if (state is AuthSuccess) {
          showAuthNotification(
            context,
            message: 'Account created! Taking you to your dashboard...',
            isError: false,
          );
          // Small delay for user to see the success message
          Future.delayed(const Duration(milliseconds: 800), () {
            if (context.mounted) {
              Navigator.of(context).pushReplacementNamed(AppRoutes.dashboard);
            }
          });
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return GestureDetector(
          behavior: HitTestBehavior.deferToChild,
          onHorizontalDragEnd: (details) {
            if (details.primaryVelocity != null &&
                details.primaryVelocity! > 300) {
              Navigator.pop(context);
            }
          },
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                ),
                tooltip: 'Back',
              ),
            ),
            extendBodyBehindAppBar: true,
            body: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppColors.landingGradient,
              ),
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 420),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Text(
                                    'Start building\nyour decks',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.splashText,
                                      fontSize: 36,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'Comfortaa',
                                      height: 1.2,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Join thousands who remember more, forget less.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Comfortaa',
                                    ),
                                  ),
                                  const SizedBox(height: 34),

                                  // Email — autofocused
                                  _AuthField(
                                    controller: _emailController,
                                    focusNode: _emailFocus,
                                    label: 'Email',
                                    icon: Icons.mail_outline_rounded,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    validator: (value) {
                                      final email = value?.trim() ?? '';
                                      final emailRegex = RegExp(
                                        r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                                      );
                                      if (email.isEmpty) {
                                        return 'Please enter your email';
                                      }
                                      if (!emailRegex.hasMatch(email)) {
                                        return 'Please enter a valid email';
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),

                                  // Password — show/hide toggle, no confirm field
                                  _AuthField(
                                    controller: _passwordController,
                                    label: 'Password',
                                    icon: Icons.lock_outline_rounded,
                                    obscureText: _obscurePassword,
                                    textInputAction: TextInputAction.done,
                                    suffixIcon: IconButton(
                                      onPressed: () => setState(
                                        () =>
                                            _obscurePassword = !_obscurePassword,
                                      ),
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                      ),
                                      tooltip: _obscurePassword
                                          ? 'Show password'
                                          : 'Hide password',
                                    ),
                                    helperText:
                                        'Use 6+ characters with letters and numbers.',
                                    validator: (value) {
                                      final pw = value ?? '';
                                      if (pw.isEmpty) {
                                        return 'Please enter a password';
                                      }
                                      if (pw.length < 6) {
                                        return 'Password must be at least 6 characters';
                                      }
                                      return null;
                                    },
                                    onFieldSubmitted: (_) => _submit(),
                                  ),
                                  const SizedBox(height: 26),

                                  // Benefit-oriented CTA
                                  SizedBox(
                                    height: 58,
                                    child: ElevatedButton(
                                      onPressed: isLoading ? null : _submit,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.splashText,
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        elevation: 8,
                                        shadowColor: const Color(0xFF9F6F70)
                                            .withValues(alpha: 0.32),
                                      ),
                                      child: isLoading
                                          ? const CircularProgressIndicator(
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                Colors.white,
                                              ),
                                            )
                                          : const Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  'Create my free account',
                                                  style: TextStyle(
                                                    fontSize: 17,
                                                    fontWeight: FontWeight.w700,
                                                    fontFamily: 'Comfortaa',
                                                  ),
                                                ),
                                                SizedBox(width: 10),
                                                Icon(
                                                  Icons.arrow_forward_rounded,
                                                ),
                                              ],
                                            ),
                                    ),
                                  ),

                                  // ToS disclaimer — subtle, no checkbox required
                                  const SizedBox(height: 12),
                                  Text(
                                    'By continuing, you agree to our Terms of Service\nand Privacy Policy.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white.withValues(alpha: 0.6),
                                      fontSize: 11,
                                      fontFamily: 'Comfortaa',
                                    ),
                                  ),
                                  const SizedBox(height: 6),

                                  // Switch to login
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(
                                        context,
                                      ).pushReplacementNamed(AppRoutes.login);
                                    },
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      textStyle: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontFamily: 'Comfortaa',
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Text(
                                          'Already have an account?',
                                          style: TextStyle(fontSize: 13),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          'Log in',
                                          style: TextStyle(
                                            color: Colors.deepPurpleAccent,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Comfortaa',
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ── _AuthField ────────────────────────────────────────────────────────────────

class _AuthField extends StatelessWidget {
  const _AuthField({
    required this.controller,
    required this.label,
    required this.icon,
    this.focusNode,
    this.keyboardType,
    this.obscureText = false,
    this.textInputAction,
    this.suffixIcon,
    this.validator,
    this.onFieldSubmitted,
    this.helperText,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onFieldSubmitted;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.splashText.withValues(alpha: 0.92),
            fontSize: 15,
            fontWeight: FontWeight.w700,
            fontFamily: 'Comfortaa',
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          obscureText: obscureText,
          textInputAction: textInputAction,
          validator: validator,
          onFieldSubmitted: onFieldSubmitted,
          style: const TextStyle(
            color: Color(0xFF7E4B4C),
            fontSize: 15,
            fontWeight: FontWeight.w700,
            fontFamily: 'Comfortaa',
          ),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppColors.splashText),
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.86),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 18,
            ),
            border: _fieldBorder(Colors.transparent),
            enabledBorder: _fieldBorder(Colors.white.withValues(alpha: 0.30)),
            focusedBorder: _fieldBorder(AppColors.splashText),
            errorBorder: _fieldBorder(const Color(0xFFE84A5F)),
            focusedErrorBorder: _fieldBorder(const Color(0xFFE84A5F)),
          ),
        ),
        if (helperText != null) ...[
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.info_outline,
                  size: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  helperText!,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Comfortaa',
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  static OutlineInputBorder _fieldBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: 1.4),
    );
  }
}
