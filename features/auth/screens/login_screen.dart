import 'package:flutter/material.dart';

import '../../donor/screens/donor_dashboard_screen.dart';
import '../../requester/screens/requester_dashboard_screen.dart';

/// Login Screen — UI only, single file, no external dependencies.
///
/// NAVIGATION:
/// The buttons below already call Navigator.pushNamed() with route names.
/// Right now those routes don't exist yet, so tapping them will show a
/// red "route not found" screen — that's expected. As soon as you build
/// your other screens (Forgot Password, Choose Role, etc.) and register
/// their route names in your MaterialApp's `routes` map, these buttons
/// will automatically navigate to them. No changes needed in this file.
///
/// Example of what to add later in your main.dart:
///
/// MaterialApp(
///   routes: {
///     '/login': (_) => const LoginScreen(),
///     '/forgot-password': (_) => const ForgotPasswordScreen(),
///     '/choose-role': (_) => const ChooseRoleScreen(),
///   },
/// )

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;

  // Colors kept local to this file so it works standalone.
  static const Color primary = Color(0xFFC62828);
  static const Color primaryLight = Color(0xFFEF5350);
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF6B6D72);
  static const Color textMuted = Color(0xFF9A9CA3);
  static const Color inputFill = Color(0xFFF1F2F4);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 32),

                      // ---- Logo ----
                      Center(
                        child: Container(
                          width: 104,
                          height: 104,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                primary.withValues(alpha: 0.10),
                                primary.withValues(alpha: 0.02),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Container(
                              width: 75,
                              height: 75,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [primaryLight, primary],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: primary.withValues(alpha: 0.35),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  const Icon(
                                    Icons.water_drop_rounded,
                                    color: Colors.white,
                                    size: 38,
                                  ),
                                  Positioned(
                                    bottom: 16,
                                    child: Icon(
                                      Icons.favorite_rounded,
                                      color: Colors.white.withValues(alpha: 0.95),
                                      size: 15,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'BloodLink',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: primary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Connecting Blood Donors with Those in Need.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: textSecondary, fontSize: 14),
                      ),

                      const SizedBox(height: 32),

                      // ---- Main card ----
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: surface,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.06),
                                blurRadius: 24,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Welcome back',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: textPrimary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Log in to continue saving lives.',
                                style: TextStyle(color: textMuted, fontSize: 12),
                              ),
                              const SizedBox(height: 24),

                              TextField(
                                decoration: InputDecoration(
                                  labelText: 'Email Address',
                                  hintText: 'you@example.com',
                                  prefixIcon: const Icon(
                                    Icons.alternate_email_rounded,
                                    color: textSecondary,
                                  ),
                                  filled: true,
                                  fillColor: inputFill,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(color: primary, width: 1.6),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              TextField(
                                obscureText: _obscurePassword,
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  hintText: 'Enter your password',
                                  prefixIcon: const Icon(
                                    Icons.lock_outline_rounded,
                                    color: textSecondary,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off_rounded
                                          : Icons.visibility_rounded,
                                      color: textSecondary,
                                    ),
                                    onPressed: () {
                                      setState(() => _obscurePassword = !_obscurePassword);
                                    },
                                  ),
                                  filled: true,
                                  fillColor: inputFill,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(color: primary, width: 1.6),
                                  ),
                                ),
                              ),

                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  // Navigates to your Forgot Password screen
                                  // once you register '/forgot-password' as a route.
                                  onPressed: () {
                                    Navigator.of(context).pushNamed('/forgot-password');
                                  },
                                  style: TextButton.styleFrom(foregroundColor: primary),
                                  child: const Text(
                                    'Forgot Password?',
                                    style: TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),

                              // Primary — Login
                              SizedBox(
                                height: 56,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(18),
                                    boxShadow: [
                                      BoxShadow(
                                        color: primary.withValues(alpha: 0.28),
                                        blurRadius: 16,
                                        offset: const Offset(0, 6),
                                      ),
                                    ],
                                  ),
                                  child: ElevatedButton(
                                    // Navigates to your home/dashboard screen
                                    // once you register '/home' as a route.
                                    onPressed: () {
                                      Navigator.of(context).pushNamed('/home');
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primary,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                    ),
                                    child: const Text(
                                      'Login',
                                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),

                              Row(
                                children: [
                                  const Expanded(child: Divider(color: Color(0xFFE7E8EA))),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Text(
                                      'OR',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: textMuted,
                                      ),
                                    ),
                                  ),
                                  const Expanded(child: Divider(color: Color(0xFFE7E8EA))),
                                ],
                              ),
                              const SizedBox(height: 20),

                              // Secondary — Create Account
                              SizedBox(
                                height: 56,
                                child: OutlinedButton(
                                  // Navigates to your Choose Role / Register
                                  // screen once you register '/choose-role'.
                                  onPressed: () {
                                    Navigator.of(context).pushNamed('/choose-role');
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: primary,
                                    side: const BorderSide(color: primary, width: 1.4),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                  ),
                                  child: const Text(
                                    'Create Account',
                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),

                              Row(
                                children: [
                                  const Expanded(child: Divider(color: Color(0xFFE7E8EA))),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Text(
                                      'PREVIEW SCREENS',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: textMuted,
                                      ),
                                    ),
                                  ),
                                  const Expanded(child: Divider(color: Color(0xFFE7E8EA))),
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Navigates straight to donor_dashboard_screen.dart
                              SizedBox(
                                height: 52,
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const DonorDashboardScreen(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.bloodtype_rounded, size: 18),
                                  label: const Text(
                                    'Preview Donor Dashboard',
                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: primary,
                                    side: const BorderSide(color: primary, width: 1.2),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Navigates straight to requester_dashboard_screen.dart
                              SizedBox(
                                height: 52,
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const RequesterDashboardScreen(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.emergency_outlined, size: 18),
                                  label: const Text(
                                    'Preview Requester Dashboard',
                                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: primary,
                                    side: const BorderSide(color: primary, width: 1.2),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // ---- Footer ----
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              foregroundColor: textSecondary,
                              textStyle: const TextStyle(fontSize: 12),
                            ),
                            child: const Text('Privacy Policy'),
                          ),
                          const Text('•', style: TextStyle(color: textMuted)),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              foregroundColor: textSecondary,
                              textStyle: const TextStyle(fontSize: 12),
                            ),
                            child: const Text('Terms & Conditions'),
                          ),
                        ],
                      ),
                      const Text(
                        'Version 1.0.0',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: textMuted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}