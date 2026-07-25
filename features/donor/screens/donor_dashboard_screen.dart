import 'package:flutter/material.dart';

/// Donor Dashboard Screen — UI only, single file, no external dependencies.
///
/// NAVIGATION:
/// - Notification icon calls Navigator.pushNamed('/notifications')
/// - Profile avatar calls Navigator.pushNamed('/profile')
/// - "Emergency Requests" quick action / "See all" calls Navigator.pushNamed('/requests')
/// - "Nearby Blood Banks" quick action / "See all" calls Navigator.pushNamed('/blood-banks')
/// - "Donation History" quick action calls Navigator.pushNamed('/donation-history')
/// - "My Profile" quick action calls Navigator.pushNamed('/profile')
/// - Each request card's "View Details" calls
///     Navigator.pushNamed('/request-details', arguments: request.id)
/// - Each blood bank card's "Get Directions" calls
///     Navigator.pushNamed('/directions', arguments: bank.id)
/// - Bottom nav taps update the selected index (UI only — wire up an
///     IndexedStack / router in your app shell).
/// Register these route names in your MaterialApp's `routes` map once
/// the matching screens exist — no changes needed in this file.

class DonorDashboardScreen extends StatefulWidget {
  static const routeName = '/donor-dashboard';
  const DonorDashboardScreen({super.key});

  @override
  State<DonorDashboardScreen> createState() => _DonorDashboardScreenState();
}

class _EmergencyRequest {
  final String id;
  final String hospitalName;
  final String bloodTypeNeeded;
  final String distance;
  final String urgency; // 'Critical' | 'Moderate' | 'Low'
  final String timePosted;

  const _EmergencyRequest({
    required this.id,
    required this.hospitalName,
    required this.bloodTypeNeeded,
    required this.distance,
    required this.urgency,
    required this.timePosted,
  });
}

class _BloodBank {
  final String id;
  final String name;
  final String distance;
  final bool isOpen;

  const _BloodBank({
    required this.id,
    required this.name,
    required this.distance,
    required this.isOpen,
  });
}

class _DonorDashboardScreenState extends State<DonorDashboardScreen> {
  // ---- Design tokens (kept local so this file works standalone) ----
  static const Color primary = Color(0xFFC62828);
  static const Color primaryLight = Color(0xFFEF5350);
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color error = Color(0xFFD32F2F);
  static const Color background = Color(0xFFF8F9FA);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1C1C1E);
  static const Color textSecondary = Color(0xFF6B6D72);
  static const Color textMuted = Color(0xFF9A9CA3);
  static const Color inputFill = Color(0xFFF1F2F4);

  bool _isAvailable = true;
  int _navIndex = 0;

  static const String _donorName = 'John';
  static const String _bloodType = 'O+';
  static const String _lastDonationDate = 'Apr 12, 2026';
  static const String _nextEligibleDate = 'Jul 12, 2026';

  static const List<_EmergencyRequest> _requests = [
    _EmergencyRequest(
      id: 'req_1',
      hospitalName: "St. Luke's Medical Center",
      bloodTypeNeeded: 'O+',
      distance: '2.4 km away',
      urgency: 'Critical',
      timePosted: '12 min ago',
    ),
    _EmergencyRequest(
      id: 'req_2',
      hospitalName: 'Bulacan Provincial Hospital',
      bloodTypeNeeded: 'A-',
      distance: '5.1 km away',
      urgency: 'Moderate',
      timePosted: '1 hr ago',
    ),
  ];

  static const List<_BloodBank> _bloodBanks = [
    _BloodBank(
      id: 'bank_1',
      name: 'Philippine Red Cross – SJDM',
      distance: '1.2 km away',
      isOpen: true,
    ),
    _BloodBank(
      id: 'bank_2',
      name: 'Bulacan Blood Center',
      distance: '3.8 km away',
      isOpen: false,
    ),
  ];

  Color _urgencyColor(String urgency) {
    switch (urgency) {
      case 'Critical':
        return error;
      case 'Moderate':
        return warning;
      default:
        return success;
    }
  }

  void _toggleAvailability() {
    setState(() => _isAvailable = !_isAvailable);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
              sliver: SliverToBoxAdapter(child: _buildTopBar()),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              sliver: SliverToBoxAdapter(child: _buildHeroCard()),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              sliver: SliverToBoxAdapter(child: _buildQuickActions()),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                  'Recent emergency requests',
                  onSeeAll: () => Navigator.of(context).pushNamed('/requests'),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
              sliver: SliverList.separated(
                itemCount: _requests.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) => _buildRequestCard(_requests[i]),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                  'Nearby blood banks',
                  onSeeAll: () => Navigator.of(context).pushNamed('/blood-banks'),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 172,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                  scrollDirection: Axis.horizontal,
                  itemCount: _bloodBanks.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, i) => _buildBloodBankCard(_bloodBanks[i]),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _toggleAvailability,
        backgroundColor: textPrimary,
        foregroundColor: Colors.white,
        icon: Icon(
          _isAvailable ? Icons.toggle_on_rounded : Icons.toggle_off_rounded,
          color: _isAvailable ? const Color(0xFF69D975) : textMuted,
        ),
        label: const Text(
          'Toggle Availability',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ---------------------------------------------------------------------
  // TOP APP BAR — greeting, profile picture, notification icon
  // ---------------------------------------------------------------------
  Widget _buildTopBar() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Good morning',
                style: TextStyle(fontSize: 12.5, color: textMuted),
              ),
              Text(
                _donorName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),
            ],
          ),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => Navigator.of(context).pushNamed('/notifications'),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(Icons.notifications_outlined, color: primary, size: 22),
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: error,
                      shape: BoxShape.circle,
                      border: Border.all(color: surface, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => Navigator.of(context).pushNamed('/profile'),
          child: CircleAvatar(
            radius: 22,
            backgroundColor: primary,
            child: const Text(
              'JR',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // HERO CARD — blood type badge, availability status, donation dates
  // ---------------------------------------------------------------------
  Widget _buildHeroCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.bloodtype_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your blood type',
                      style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.75)),
                    ),
                    const Text(
                      _bloodType,
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: (_isAvailable ? success : textMuted).withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: _isAvailable ? const Color(0xFF69D975) : Colors.white70,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      _isAvailable ? 'Available' : 'Unavailable',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(height: 1, color: Colors.white.withValues(alpha: 0.18)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Last donation',
                      style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.7)),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      _lastDonationDate,
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Next eligible',
                      style: TextStyle(fontSize: 11, color: Colors.white.withValues(alpha: 0.7)),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      _nextEligibleDate,
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // QUICK ACTIONS — 2x2 grid
  // ---------------------------------------------------------------------
  Widget _buildQuickActions() {
    final actions = [
      (
        icon: Icons.emergency_outlined,
        label: 'Emergency Requests',
        iconColor: primary,
        bgColor: primary.withValues(alpha: 0.08),
        route: '/requests',
      ),
      (
        icon: Icons.local_hospital_outlined,
        label: 'Nearby Blood Banks',
        iconColor: const Color(0xFF1565C0),
        bgColor: const Color(0xFF1565C0).withValues(alpha: 0.08),
        route: '/blood-banks',
      ),
      (
        icon: Icons.history_rounded,
        label: 'Donation History',
        iconColor: success,
        bgColor: success.withValues(alpha: 0.08),
        route: '/donation-history',
      ),
      (
        icon: Icons.person_outline_rounded,
        label: 'My Profile',
        iconColor: warning,
        bgColor: warning.withValues(alpha: 0.12),
        route: '/profile',
      ),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.6,
      children: actions.map((a) {
        return InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => Navigator.of(context).pushNamed(a.route),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: a.bgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(a.icon, color: a.iconColor, size: 20),
                ),
                Text(
                  a.label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ---------------------------------------------------------------------
  // Shared section header with "See all"
  // ---------------------------------------------------------------------
  Widget _buildSectionHeader(String title, {required VoidCallback onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w700,
            color: textPrimary,
          ),
        ),
        TextButton(
          onPressed: onSeeAll,
          style: TextButton.styleFrom(
            foregroundColor: primary,
            padding: EdgeInsets.zero,
            minimumSize: const Size(0, 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const Text(
            'See all',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // Recent emergency request card
  // ---------------------------------------------------------------------
  Widget _buildRequestCard(_EmergencyRequest request) {
    final urgencyColor = _urgencyColor(request.urgency);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: urgencyColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.local_hospital_outlined, color: urgencyColor, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.hospitalName,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${request.distance} · Posted ${request.timePosted}',
                      style: const TextStyle(fontSize: 11.5, color: textMuted),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: urgencyColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  request.urgency,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: urgencyColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: inputFill,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Needs ${request.bloodTypeNeeded}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                height: 36,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pushNamed(
                    '/request-details',
                    arguments: request.id,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'View Details',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Nearby blood bank card (horizontal scroll)
  // ---------------------------------------------------------------------
  Widget _buildBloodBankCard(_BloodBank bank) {
    return Container(
      width: 190,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: (bank.isOpen ? success : textMuted).withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.water_drop_outlined,
              color: bank.isOpen ? success : textMuted,
              size: 18,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            bank.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            bank.distance,
            style: const TextStyle(fontSize: 11.5, color: textMuted),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: (bank.isOpen ? success : textMuted).withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              bank.isOpen ? 'Open now' : 'Closed',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: bank.isOpen ? success : textSecondary,
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            height: 36,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pushNamed(
                '/directions',
                arguments: bank.id,
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: primary,
                backgroundColor: primary.withValues(alpha: 0.06),
                side: BorderSide.none,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Get Directions',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // BOTTOM NAVIGATION — Home, Requests, Notifications, Profile
  // ---------------------------------------------------------------------
  Widget _buildBottomNav() {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: surface,
        border: Border(top: BorderSide(color: inputFill, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.home_rounded, 'Home', 0),
              _navItem(Icons.volunteer_activism_outlined, 'Requests', 1),
              _navItem(Icons.notifications_outlined, 'Alerts', 2),
              _navItem(Icons.person_outline_rounded, 'Profile', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final selected = _navIndex == index;
    return InkWell(
      onTap: () => setState(() => _navIndex = index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: selected ? primary : textMuted),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? primary : textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}