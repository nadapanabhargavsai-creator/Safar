// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../animations/animated_ride_button.dart';
import '../animations/safar_motion.dart';
import '../services/safar_backend_client.dart';
import '../state/safar_app_state.dart';
import '../theme/safar_theme.dart';
import '../widgets/safar_brand.dart';
import 'main_shell.dart';

/// Student Login and Registration screen.
class AuthScreen extends StatefulWidget {
  final SafarAppState appState;

  const AuthScreen({super.key, required this.appState});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isRegister = false;
  bool _obscurePassword = true;
  bool _submitting = false;
  String? _authError;

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _collegeController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _collegeController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _submitting = true;
      _authError = null;
    });

    try {
      if (_isRegister) {
        await widget.appState.registerWithBackend(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          college: _collegeController.text.trim(),
          password: _passwordController.text,
        );
      } else {
        final email = _emailController.text.trim();
        final password = _passwordController.text;
        try {
          await widget.appState.loginWithBackend(
            email: email,
            password: password,
          );
        } on SafarApiException catch (e) {
          // If the sample student hasn't been seeded/migrated in this DB yet,
          // bootstrap it via DEMO MODE so "Fill Sample Student Credentials" always works.
          final isSampleStudent =
              email.toLowerCase() == 'aarav.reddy@cmrec.ac.in' &&
              password == 'safar2026';
          if (isSampleStudent && e.code == 'UNAUTHORIZED') {
            await widget.appState.enterDemoMode();
          } else {
            rethrow;
          }
        }
      }
      if (!mounted) return;
      setState(() => _submitting = false);
      Navigator.of(context).pushReplacement(
        SafarPageRoute(
          builder: (_) => MainShell(appState: widget.appState),
        ),
      );
    } on SafarApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _authError = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _authError = e.toString();
      });
    }
  }

  void _fillDemoStudent() {
    setState(() {
      _authError = null;
      _emailController.text = 'aarav.reddy@cmrec.ac.in';
      _passwordController.text = 'safar2026';
      if (_isRegister) {
        _nameController.text = 'Aarav Reddy';
        _collegeController.text = 'CMR Engineering College (CMREC), Kandlakoya';
      }
    });
  }

  Future<void> _enterDemoMode() async {
    setState(() {
      _submitting = true;
      _authError = null;
    });
    try {
      await widget.appState.enterDemoMode();
      if (!mounted) return;
      setState(() => _submitting = false);
      Navigator.of(context).pushReplacement(
        SafarPageRoute(
          builder: (_) => MainShell(appState: widget.appState),
        ),
      );
    } on SafarApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _authError = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _authError = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0E1B1A),
              SafarColors.bgDeep,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        SafarLogoMark(size: 48),
                        SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Safar.',
                                style: TextStyle(
                                  color: SafarColors.textPrimary,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'One Platform. Endless Connections.',
                                style: TextStyle(
                                  color: SafarColors.textSecondary,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const LiveBackendBadge(
                      label: 'SERVERPOD AUTH · POSTGRESQL',
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: SafarColors.bgSurface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: SafarColors.borderSubtle),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: SafarColors.bgDeep,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: SafarColors.borderSubtle,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _AuthTabButton(
                                      label: 'Sign In',
                                      selected: !_isRegister,
                                      onTap: () =>
                                          setState(() => _isRegister = false),
                                    ),
                                  ),
                                  Expanded(
                                    child: _AuthTabButton(
                                      label: 'Student Sign Up',
                                      selected: _isRegister,
                                      onTap: () =>
                                          setState(() => _isRegister = true),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              _isRegister
                                  ? 'Create your student mobility pass'
                                  : 'Welcome back to campus carpooling',
                              style: const TextStyle(
                                color: SafarColors.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _isRegister
                                  ? 'Verify with your college email to share rides safely.'
                                  : 'Sign in with your university email to continue.',
                              style: const TextStyle(
                                color: SafarColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 20),
                            if (_isRegister) ...[
                              TextFormField(
                                controller: _nameController,
                                textInputAction: TextInputAction.next,
                                decoration: const InputDecoration(
                                  labelText: 'Full Name',
                                  hintText: 'e.g. Aarav Mehta',
                                  prefixIcon: Icon(LucideIcons.user, size: 18),
                                ),
                                validator: (value) {
                                  if (_isRegister &&
                                      (value == null || value.trim().length < 2)) {
                                    return 'Enter your full name';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                controller: _collegeController,
                                textInputAction: TextInputAction.next,
                                decoration: const InputDecoration(
                                  labelText: 'College / University',
                                  hintText: 'e.g. CMR Engineering College (CMREC)',
                                  prefixIcon: Icon(LucideIcons.graduationCap, size: 18),
                                ),
                                validator: (value) {
                                  if (_isRegister &&
                                      (value == null || value.trim().length < 2)) {
                                    return 'Enter your college name';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                            ],
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'College Email',
                                hintText: 'name@cmrec.ac.in',
                                prefixIcon: Icon(LucideIcons.mail, size: 18),
                              ),
                              validator: (value) {
                                final v = value?.trim() ?? '';
                                if (!v.contains('@') || !v.contains('.')) {
                                  return 'Enter a valid student email';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              onFieldSubmitted: (_) => _submit(),
                              decoration: InputDecoration(
                                labelText: 'Password',
                                hintText: 'Minimum 6 characters',
                                prefixIcon: const Icon(LucideIcons.lock, size: 18),
                                suffixIcon: IconButton(
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                  icon: Icon(
                                    _obscurePassword
                                        ? LucideIcons.eye
                                        : LucideIcons.eyeOff,
                                    size: 18,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return 'Password must be at least 6 characters';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),
                            if (_authError != null) ...[
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: SafarColors.coral.withValues(
                                    alpha: 0.14,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: SafarColors.coral.withValues(
                                      alpha: 0.45,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.error_outline_rounded,
                                      color: SafarColors.coral,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _authError!,
                                        style: const TextStyle(
                                          color: SafarColors.coral,
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                            ],
                            AnimatedRideButton(
                              label: _isRegister
                                  ? 'Create Student Account'
                                  : 'Continue to Safar',
                              icon: LucideIcons.car,
                              isLoading: _submitting,
                              driveForwardOnTap: true,
                              onPressed: _submit,
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: _submitting ? null : _fillDemoStudent,
                              icon: const Icon(LucideIcons.sparkles, size: 16),
                              label: const Text('Fill Sample Student Credentials'),
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: _submitting ? null : _enterDemoMode,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: SafarColors.emerald,
                                side: BorderSide(
                                  color: SafarColors.emerald.withValues(alpha: 0.45),
                                ),
                              ),
                              icon: const Icon(LucideIcons.zap, size: 16),
                              label: const Text('DEMO MODE · Seed Hyderabad & Enter'),
                            ),
                          ],
                        ),
                      ),
                    ),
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

class _AuthTabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _AuthTabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: selected ? SafarColors.bgElevated : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: selected
                ? SafarColors.emerald.withValues(alpha: 0.45)
                : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected
                ? SafarColors.emeraldBright
                : SafarColors.textSecondary,
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
