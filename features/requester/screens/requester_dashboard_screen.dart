import 'package:flutter/material.dart';

/// Requester Dashboard Screen — UI only, single file, no external dependencies.
///
/// NAVIGATION:
/// - Notification icon calls Navigator.pushNamed('/notifications')
/// - Profile avatar calls Navigator.pushNamed('/profile')
/// - "Request Blood" hero button calls Navigator.pushNamed('/create-request')
/// - "Create Blood Request" quick action calls Navigator.pushNamed('/create-request')
/// - "Track Requests" quick action calls Navigator.pushNamed('/requests')
/// - "Nearby Blood Banks" quick action / "See all" calls Navigator.pushNamed('/blood-banks')
/// - "Request History" quick action calls Navigator.pushNamed('/request-history')
/// - Each active request card's "View Details" calls
///     Navigator.pushNamed('/request-details', arguments: request.id)
/// - Each blood bank card's "View" calls
///     Navigator.pushNamed('/blood-bank-details', arguments: bank.id)
/// - Bottom nav taps update the selected index (UI only — wire up an
///     IndexedStack / router in your app shell).
/// Register these route names in your MaterialApp's `routes` map once
/// the matching screens exist — no changes needed in this file.

class RequesterDashboardScreen extends StatefulWidget {
  static const routeName = '/requester-dashboard';
  const RequesterDashboardScreen({super.key});

  @override
  State<RequesterDashboardScreen> createState() => _RequesterDashboardScreenState();
}

class _ActiveRequest {
  final String id;
  final String patientName;
  final String bloodType;
  final int unitsNeeded;
  final String hospital;
  final String status; // 'Pending' | 'Matched' | 'In Progress' | 'Fulfilled'

  const _ActiveRequest({
    required this.id,
    required this.patientName,
    required this.bloodType,
    required this.unitsNeeded,
    required this.hospital,
    required this.status,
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

class _RequesterDashboardScreenState extends State<RequesterDashboardScreen> {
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

  int _navIndex = 0;

  static const String _requesterName = 'Maria';

  static const List<_ActiveRequest> _activeRequests = [
    _ActiveRequest(
      id: 'act_1',
      patientName: 'Rosa Santos',
      bloodType: 'B+',
      unitsNeeded: 3,
      hospital: "St. Luke's Medical Center",
      status: 'Matched',
    ),
    _ActiveRequest(
      id: 'act_2',
      patientName: 'Ramon Cruz',
      bloodType: 'O-',
      unitsNeeded: 2,
      hospital: 'Bulacan Provincial Hospital',
      status: 'Pending',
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

  Color _statusColor(String status) {
    switch (status) {
      case 'Matched':
        return success;
      case 'In Progress':
        return const Color(0xFF1565C0);
      case 'Fulfilled':
        return textMuted;
      default:
        return warning;
    }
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
              sliver: SliverToBoxAdapter(child: _buildHeroBanner()),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              sliver: SliverToBoxAdapter(child: _buildQuickActions()),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                  'Active requests',
                  onSeeAll: () => Navigator.of(context).pushNamed('/requests'),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
              sliver: SliverList.separated(
                itemCount: _activeRequests.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) => _buildRequestCard(_activeRequests[i]),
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
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              sliver: SliverToBoxAdapter(child: _buildEmergencyTipsCard()),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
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
                'Hello',
                style: TextStyle(fontSize: 12.5, color: textMuted),
              ),
              Text(
                _requesterName,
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
              'M',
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
  // HERO BANNER — "Need Blood?" prompt with primary CTA
  // ---------------------------------------------------------------------
  Widget _buildHeroBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Need blood?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Submit an emergency request quickly.',
                  style: TextStyle(fontSize: 12.5, color: Colors.white.withValues(alpha: 0.85)),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 44,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.of(context).pushNamed('/create-request'),
                    icon: const Icon(Icons.bloodtype_rounded, size: 18),
                    label: const Text(
                      'Request Blood',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primary,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.emergency_outlined, color: Colors.white, size: 28),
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
        icon: Icons.add_circle_outline_rounded,
        label: 'Create Blood Request',
        iconColor: primary,
        bgColor: primary.withValues(alpha: 0.08),
        route: '/create-request',
      ),
      (
        icon: Icons.track_changes_outlined,
        label: 'Track Requests',
        iconColor: const Color(0xFF1565C0),
        bgColor: const Color(0xFF1565C0).withValues(alpha: 0.08),
        route: '/requests',
      ),
      (
        icon: Icons.local_hospital_outlined,
        label: 'Nearby Blood Banks',
        iconColor: success,
        bgColor: success.withValues(alpha: 0.08),
        route: '/blood-banks',
      ),
      (
        icon: Icons.history_rounded,
        label: 'Request History',
        iconColor: warning,
        bgColor: warning.withValues(alpha: 0.12),
        route: '/request-history',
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
  // Active request card
  // ---------------------------------------------------------------------
  Widget _buildRequestCard(_ActiveRequest request) {
    final statusColor = _statusColor(request.status);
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
                  color: primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.person_outline_rounded, color: primary, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.patientName,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      request.hospital,
                      style: const TextStyle(fontSize: 11.5, color: textMuted),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  request.status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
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
                  '${request.bloodType} · ${request.unitsNeeded} units',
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
                '/blood-bank-details',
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
                'View',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Emergency tips card — reminders
  // ---------------------------------------------------------------------
  Widget _buildEmergencyTipsCard() {
    final tips = [
      (icon: Icons.calendar_month_outlined, text: 'Donate blood regularly.'),
      (icon: Icons.bloodtype_outlined, text: 'Know your blood type.'),
      (icon: Icons.phone_in_talk_outlined, text: 'Emergency hotline: 911 / (02) 8790-2300.'),
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: warning.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: warning.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.info_outline_rounded, color: warning, size: 18),
              ),
              const SizedBox(width: 10),
              const Text(
                'Reminder',
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...tips.map(
            (tip) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(tip.icon, size: 16, color: textSecondary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      tip.text,
                      style: const TextStyle(fontSize: 12.5, color: textSecondary, height: 1.4),
                    ),
                  ),
                ],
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