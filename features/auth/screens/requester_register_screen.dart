import 'package:flutter/material.dart';

/// Requester Registration Screen — UI only, single file, no external dependencies.
/// 3-step flow: Account Info -> Personal Info -> Review & Submit.
///
/// NAVIGATION:
/// - "Create Account" (final step) calls
///     Navigator.pushNamed('/registration-success', arguments: 'requester')
/// - "Login" at the bottom calls Navigator.pushNamed('/login')
/// Register these route names in your MaterialApp's `routes` map once
/// the matching screens exist — no changes needed in this file.

class RequesterRegisterScreen extends StatefulWidget {
  static const routeName = '/requester-register';
  const RequesterRegisterScreen({super.key});

  @override
  State<RequesterRegisterScreen> createState() => _RequesterRegisterScreenState();
}

class _RequesterRegisterScreenState extends State<RequesterRegisterScreen> {
  // ---- Design tokens (kept local so this file works standalone) ----
  static const Color primary = Color(0xFFC62828);
  static const Color primaryLight = Color(0xFFEF5350);
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF6B6D72);
  static const Color textMuted = Color(0xFF9A9CA3);
  static const Color inputFill = Color(0xFFF1F2F4);

  static const int totalSteps = 3;
  int _currentStep = 0;

  // ---- Step 1 state ----
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  // ---- Step 2 state ----
  DateTime? _dob;
  String? _sex;
  final _provinceController = TextEditingController();
  final _cityController = TextEditingController();
  final _barangayController = TextEditingController();
  final _streetController = TextEditingController();
  final _emergencyNumberController = TextEditingController();
  final _relationshipController = TextEditingController();

  // ---- Step 3 state ----
  bool _certified = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _provinceController.dispose();
    _cityController.dispose();
    _barangayController.dispose();
    _streetController.dispose();
    _emergencyNumberController.dispose();
    _relationshipController.dispose();
    super.dispose();
  }

  String get _dobLabel {
    if (_dob == null) return '—';
    return '${_dob!.month.toString().padLeft(2, '0')}/'
        '${_dob!.day.toString().padLeft(2, '0')}/${_dob!.year}';
  }

  String get _addressLabel {
    final parts = [
      _streetController.text,
      _barangayController.text,
      _cityController.text,
      _provinceController.text,
    ].where((s) => s.trim().isNotEmpty).toList();
    return parts.isEmpty ? '—' : parts.join(', ');
  }

  void _goNext() {
    if (_currentStep < totalSteps - 1) {
      setState(() => _currentStep++);
    } else {
      if (!_certified) return;
      // Final step -> create account (UI only, navigation stub)
      Navigator.of(context).pushNamed(
        '/registration-success',
        arguments: 'requester',
      );
    }
  }

  void _goBack() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildStepContent(),
                    const SizedBox(height: 28),
                    _buildPrimaryButton(),
                    if (_currentStep == 0) ...[
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Already have an account?',
                            style: TextStyle(fontSize: 14, color: textSecondary),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pushNamed('/login');
                            },
                            style: TextButton.styleFrom(foregroundColor: primary),
                            child: const Text(
                              'Login',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // HEADER — back button, "Step X of 3", segmented progress bar
  // ---------------------------------------------------------------------
  Widget _buildHeader() {
    const stepTitles = [
      'Account Information',
      'Personal Information',
      'Review Information',
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: textPrimary,
                  size: 20,
                ),
                onPressed: _goBack,
              ),
              const SizedBox(width: 4),
              Text(
                'Step ${_currentStep + 1} of $totalSteps',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: List.generate(totalSteps, (i) {
                final active = i <= _currentStep;
                return Expanded(
                  child: Container(
                    height: 6,
                    margin: EdgeInsets.only(
                      right: i == totalSteps - 1 ? 0 : 6,
                    ),
                    decoration: BoxDecoration(
                      color: active ? primary : inputFill,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              stepTitles[_currentStep],
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildStep1();
      case 1:
        return _buildStep2();
      default:
        return _buildStep3();
    }
  }

  Widget _buildPrimaryButton() {
    final isLastStep = _currentStep == totalSteps - 1;
    final disabled = isLastStep && !_certified;
    return SizedBox(
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: disabled
              ? []
              : [
                  BoxShadow(
                    color: primary.withValues(alpha: 0.28),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
        ),
        child: ElevatedButton(
          onPressed: disabled ? null : _goNext,
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            disabledBackgroundColor: primary.withValues(alpha: 0.4),
            disabledForegroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Text(
            isLastStep ? 'Create Account' : 'Next',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Shared field helper
  // ---------------------------------------------------------------------
  Widget _field({
    required String label,
    required String hint,
    TextEditingController? controller,
    IconData? icon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon, color: textSecondary) : null,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: inputFill,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primary, width: 1.6),
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: primary,
          letterSpacing: 0.4,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // STEP 1 — Account Information
  // ---------------------------------------------------------------------
  Widget _buildStep1() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _field(
            label: 'Full Name',
            hint: 'Juan Dela Cruz',
            controller: _fullNameController,
            icon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 16),
          _field(
            label: 'Email Address',
            hint: 'you@example.com',
            controller: _emailController,
            icon: Icons.alternate_email_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          _field(
            label: 'Mobile Number',
            hint: '+63 9XX XXX XXXX',
            controller: _mobileController,
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          _field(
            label: 'Password',
            hint: 'Create a password',
            controller: _passwordController,
            icon: Icons.lock_outline_rounded,
            obscureText: _obscurePassword,
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                color: textSecondary,
              ),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            ),
          ),
          const SizedBox(height: 16),
          _field(
            label: 'Confirm Password',
            hint: 'Re-enter your password',
            controller: _confirmPasswordController,
            icon: Icons.lock_outline_rounded,
            obscureText: _obscureConfirm,
            suffixIcon: IconButton(
              icon: Icon(
                _obscureConfirm ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                color: textSecondary,
              ),
              onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // STEP 2 — Personal Information + Address + Emergency Contact
  // ---------------------------------------------------------------------
  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _field(
                label: 'Date of Birth',
                hint: 'MM / DD / YYYY',
                icon: Icons.cake_outlined,
                readOnly: true,
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(1940),
                    lastDate: DateTime.now(),
                    initialDate: DateTime(2000, 1, 1),
                  );
                  if (picked != null) setState(() => _dob = picked);
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _sex,
                decoration: InputDecoration(
                  labelText: 'Sex',
                  prefixIcon: const Icon(Icons.wc_rounded, color: textSecondary),
                  filled: true,
                  fillColor: inputFill,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: const ['Male', 'Female']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _sex = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sectionLabel('ADDRESS'),
              const SizedBox(height: 8),
              _field(
                label: 'Province',
                hint: 'e.g. Bulacan',
                controller: _provinceController,
                icon: Icons.map_outlined,
              ),
              const SizedBox(height: 16),
              _field(
                label: 'City',
                hint: 'e.g. San Jose del Monte',
                controller: _cityController,
                icon: Icons.location_city_outlined,
              ),
              const SizedBox(height: 16),
              _field(
                label: 'Barangay',
                hint: 'e.g. Poblacion',
                controller: _barangayController,
                icon: Icons.holiday_village_outlined,
              ),
              const SizedBox(height: 16),
              _field(
                label: 'Street Address',
                hint: 'House No., Street',
                controller: _streetController,
                icon: Icons.home_outlined,
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () {
                    // UI only — location stub.
                  },
                  icon: const Icon(Icons.my_location_rounded, size: 20),
                  label: const Text(
                    'Use Current Location',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primary,
                    side: const BorderSide(color: primary, width: 1.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sectionLabel('EMERGENCY CONTACT'),
              const SizedBox(height: 8),
              _field(
                label: 'Emergency Contact Number',
                hint: '+63 9XX XXX XXXX',
                controller: _emergencyNumberController,
                icon: Icons.contact_phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              _field(
                label: 'Relationship',
                hint: 'e.g. Spouse, Parent, Sibling',
                controller: _relationshipController,
                icon: Icons.diversity_1_outlined,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // STEP 3 — Review Information
  // ---------------------------------------------------------------------
  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: primary,
                    child: Text(
                      _initialsFrom(_fullNameController.text),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _fullNameController.text.trim().isEmpty
                              ? 'Full Name'
                              : _fullNameController.text.trim(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            color: textPrimary,
                          ),
                        ),
                        Text(
                          _emailController.text.trim().isEmpty
                              ? 'email@example.com'
                              : _emailController.text.trim(),
                          style: const TextStyle(fontSize: 12.5, color: textMuted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Divider(height: 1, color: inputFill),
              ),
              _reviewRow('Mobile Number', _valueOrDash(_mobileController.text)),
              _reviewRow('Date of Birth', _dobLabel),
              _reviewRow('Sex', _sex ?? '—'),
              _reviewRow('Address', _addressLabel),
              _reviewRow('Emergency Contact', _valueOrDash(_emergencyNumberController.text)),
              _reviewRow('Relationship', _valueOrDash(_relationshipController.text)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => setState(() => _certified = !_certified),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: inputFill,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: _certified,
                  activeColor: primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  onChanged: (v) => setState(() => _certified = v ?? false),
                ),
                const SizedBox(width: 4),
                const Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      'I certify that the information provided is true and correct.',
                      style: TextStyle(fontSize: 12.5, color: textSecondary, height: 1.4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _reviewRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(fontSize: 12.5, color: textMuted),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _valueOrDash(String value) => value.trim().isEmpty ? '—' : value.trim();

  String _initialsFrom(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return '?';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1)).toUpperCase();
  }
}