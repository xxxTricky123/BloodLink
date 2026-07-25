import 'package:flutter/material.dart';

/// Donor Registration Screen — UI only, single file, no external dependencies.
/// 4-step flow: Account Info -> Personal Info -> Blood Info -> Verification.
///
/// NAVIGATION:
/// - "Create Donor Account" (final step) calls
///     Navigator.pushNamed('/registration-success', arguments: 'donor')
/// - "Login" at the bottom calls Navigator.pushNamed('/login')
/// Register these route names in your MaterialApp's `routes` map once
/// the matching screens exist — no changes needed in this file.

class DonorRegisterScreen extends StatefulWidget {
  static const routeName = '/donor-register';
  const DonorRegisterScreen({super.key});

  @override
  State<DonorRegisterScreen> createState() => _DonorRegisterScreenState();
}

class _DonorRegisterScreenState extends State<DonorRegisterScreen> {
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

  static const int totalSteps = 4;
  int _currentStep = 0;

  // Step 1 state
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  // Step 2 state
  DateTime? _dob;
  String? _sex;

  // Step 3 state
  String? _bloodType;
  bool _availableToDonate = true;

  // Step 4 state
  bool _hasUploadedDocument = false;

  static const List<String> _bloodTypes = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-',
    "I Don't Know My Blood Type",
  ];

  int? get _age {
    if (_dob == null) return null;
    final now = DateTime.now();
    int age = now.year - _dob!.year;
    if (now.month < _dob!.month ||
        (now.month == _dob!.month && now.day < _dob!.day)) {
      age--;
    }
    return age;
  }

  void _goNext() {
    if (_currentStep < totalSteps - 1) {
      setState(() => _currentStep++);
    } else {
      // Final step -> create account (UI only, navigation stub)
      Navigator.of(context).pushNamed(
        '/registration-success',
        arguments: 'donor',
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
  // HEADER — back button, "Step X of 4", segmented progress bar
  // ---------------------------------------------------------------------
  Widget _buildHeader() {
    const stepTitles = [
      'Account Information',
      'Personal Information',
      'Blood Information',
      'Blood Type Verification',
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
      case 2:
        return _buildStep3();
      default:
        return _buildStep4();
    }
  }

  Widget _buildPrimaryButton() {
    final isLastStep = _currentStep == totalSteps - 1;
    return SizedBox(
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
          onPressed: _goNext,
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Text(
            isLastStep ? 'Create Donor Account' : 'Next',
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
    IconData? icon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return TextField(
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

  // ---------------------------------------------------------------------
  // STEP 1 — Account Information
  // ---------------------------------------------------------------------
  Widget _buildStep1() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _field(label: 'Full Name', hint: 'Juan Dela Cruz', icon: Icons.person_outline_rounded),
          const SizedBox(height: 16),
          _field(label: 'Email Address', hint: 'you@example.com', icon: Icons.alternate_email_rounded),
          const SizedBox(height: 16),
          _field(
            label: 'Mobile Number',
            hint: '+63 9XX XXX XXXX',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          _field(
            label: 'Password',
            hint: 'Create a password',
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
  // STEP 2 — Personal Information + Address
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: inputFill,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.badge_outlined, color: textSecondary),
                    const SizedBox(width: 12),
                    Text(
                      _age != null ? 'Age: $_age years old' : 'Age (auto-calculated)',
                      style: const TextStyle(color: textSecondary, fontSize: 14),
                    ),
                  ],
                ),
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
              const SizedBox(height: 16),
              _field(
                label: 'Weight (kg)',
                hint: 'e.g. 60',
                icon: Icons.monitor_weight_outlined,
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Address',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: textPrimary),
              ),
              const SizedBox(height: 12),
              _field(label: 'Province', hint: 'e.g. Bulacan', icon: Icons.map_outlined),
              const SizedBox(height: 16),
              _field(label: 'City', hint: 'e.g. San Jose del Monte', icon: Icons.location_city_outlined),
              const SizedBox(height: 16),
              _field(label: 'Barangay', hint: 'e.g. Poblacion', icon: Icons.holiday_village_outlined),
              const SizedBox(height: 16),
              _field(label: 'Street Address', hint: 'House No., Street', icon: Icons.home_outlined),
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
      ],
    );
  }

  // ---------------------------------------------------------------------
  // STEP 3 — Blood Information
  // ---------------------------------------------------------------------
  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _bloodType,
                decoration: InputDecoration(
                  labelText: 'Blood Type',
                  prefixIcon: const Icon(Icons.bloodtype_rounded, color: primary),
                  filled: true,
                  fillColor: inputFill,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: _bloodTypes
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) => setState(() => _bloodType = v),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: warning.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info_outline_rounded, color: warning, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "If you don't know your blood type, you can still register. "
                        "However, you must verify your blood type before becoming "
                        "eligible to donate.",
                        style: TextStyle(
                          fontSize: 12.5,
                          color: warning.withValues(alpha: 0.95),
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _card(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Available to Donate',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: textPrimary),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'You can change this anytime from your profile.',
                      style: TextStyle(fontSize: 12, color: textSecondary),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _availableToDonate,
                activeThumbColor: Colors.white,
                activeTrackColor: primary,
                onChanged: (v) => setState(() => _availableToDonate = v),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // STEP 4 — Blood Type Verification
  // ---------------------------------------------------------------------
  Widget _buildStep4() {
    const acceptedDocs = [
      'Blood Typing Laboratory Result',
      'Blood Donor Card',
      'Hospital Medical Record',
      'Previous Donation Certificate',
      'Philippine Red Cross Blood Type Card',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Upload proof of your blood type.',
          style: TextStyle(fontSize: 14, color: textSecondary),
        ),
        const SizedBox(height: 16),
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Accepted Documents',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: textPrimary),
              ),
              const SizedBox(height: 10),
              ...acceptedDocs.map(
                (doc) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle_outline_rounded, size: 16, color: success),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          doc,
                          style: const TextStyle(fontSize: 13, color: textSecondary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Large upload area
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => setState(() => _hasUploadedDocument = true),
          child: DottedUploadArea(hasUpload: _hasUploadedDocument),
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _hasUploadedDocument = true),
                  icon: const Icon(Icons.camera_alt_outlined, size: 18),
                  label: const Text('Take Photo', style: TextStyle(fontWeight: FontWeight.w600)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primary,
                    side: const BorderSide(color: primary, width: 1.4),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _hasUploadedDocument = true),
                  icon: const Icon(Icons.photo_library_outlined, size: 18),
                  label: const Text('Choose from Gallery', style: TextStyle(fontWeight: FontWeight.w600)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primary,
                    side: const BorderSide(color: primary, width: 1.4),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: primaryLight.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.verified_user_outlined, color: primary, size: 20),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Your uploaded document will only be reviewed by authorized '
                  'Blood Bank personnel.',
                  style: TextStyle(fontSize: 12.5, color: textSecondary, height: 1.4),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Dashed-border upload placeholder used in Step 4.
class DottedUploadArea extends StatelessWidget {
  final bool hasUpload;
  const DottedUploadArea({super.key, required this.hasUpload});

  static const Color primary = Color(0xFFC62828);
  static const Color inputFill = Color(0xFFF1F2F4);
  static const Color textSecondary = Color(0xFF6B6D72);
  static const Color success = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        color: inputFill,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: hasUpload ? success : primary.withValues(alpha: 0.35),
          width: 1.6,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            hasUpload ? Icons.check_circle_rounded : Icons.cloud_upload_outlined,
            size: 40,
            color: hasUpload ? success : primary,
          ),
          const SizedBox(height: 10),
          Text(
            hasUpload ? 'Document ready for review' : 'Tap to upload document',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: hasUpload ? success : textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}