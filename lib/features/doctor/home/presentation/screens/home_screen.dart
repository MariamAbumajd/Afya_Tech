import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../routing/route_names.dart';

import '../../../../../core/models/appointment_model.dart';
import '../../../../../core/state/appointments_state.dart';

class DoctorProfile {
  final String name;
  final String clinicName;
  final String city;

  DoctorProfile({
    required this.name,
    required this.clinicName,
    required this.city,
  });
}

enum DashboardStateStatus { initial, loading, loaded, error }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DashboardStateStatus _status = DashboardStateStatus.initial;
  DoctorProfile? _profile;
  final AppointmentsState _appointmentsState = AppointmentsState();
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _appointmentsState.addListener(_onAppointmentsChanged);
    _loadDashboardData();
  }

  @override
  void dispose() {
    _appointmentsState.removeListener(_onAppointmentsChanged);
    super.dispose();
  }

  void _onAppointmentsChanged() {
    if (mounted) setState(() {});
  }

  List<Appointment> get _appointments {
    final now = DateTime.now();
    return _appointmentsState.allAppointments.where((a) =>
        a.date.year == now.year &&
        a.date.month == now.month &&
        a.date.day == now.day).toList();
  }

  Future<void> _loadDashboardData({bool isRefresh = false}) async {
    if (!isRefresh && _status != DashboardStateStatus.loaded) {
      setState(() {
        _status = DashboardStateStatus.loading;
      });
    }

    try {
      // Simulate network request
      await Future.delayed(const Duration(seconds: 2));

      // Development / Sample Data
      _profile = DoctorProfile(
        name: 'Dr. Ahmed Ali',
        clinicName: "Dr. Ahmed's Clinic",
        city: 'Nasr City',
      );

      if (mounted) {
        setState(() {
          _status = DashboardStateStatus.loaded;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _status = DashboardStateStatus.error;
        });
      }
    }
  }

  int get _waitingCount => _appointments.where((a) => a.status == 'Waiting').length;
  int get _inConsultationCount => _appointments.where((a) => a.status == 'In Consultation').length;
  int get _completedCount => _appointments.where((a) => a.status == 'Completed').length;

  void _safeNavigate(String? route) {
    if (route == null) return;
    if (!_isNavigating) {
      setState(() => _isNavigating = true);
      context.push(route).then((_) {
        if (mounted) setState(() => _isNavigating = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
              color: const Color(0xFF67C7CF),
              child: _status == DashboardStateStatus.loaded && _profile != null
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Row(
                              children: [
                                ClipOval(
                                  child: Image.asset(
                                    'assets/ui/logo.png',
                                    width: 42,
                                    height: 42,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome back ,',
                                      style: AppTextStyles.body.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      _profile!.name,
                                      style: AppTextStyles.title.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.notifications_none_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${_profile!.clinicName} - ${_profile!.city}',
                          style: AppTextStyles.body.copyWith(
                            color: Colors.white.withValues(alpha: 0.95),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    )
                  : _buildHeaderPlaceholder(),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _loadDashboardData(isRefresh: true),
                color: AppColors.deepTeal,
                child: _buildBody(),
              ),
            ),
            _bottomNav(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderPlaceholder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Row(
              children: [
                const PulsePlaceholder(width: 42, height: 42, borderRadius: 21, color: Colors.white24),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    PulsePlaceholder(width: 100, height: 14, color: Colors.white24),
                    SizedBox(height: 6),
                    PulsePlaceholder(width: 140, height: 20, color: Colors.white24),
                  ],
                ),
              ],
            ),
            const Spacer(),
            const PulsePlaceholder(width: 42, height: 42, borderRadius: 21, color: Colors.white24),
          ],
        ),
        const SizedBox(height: 12),
        const PulsePlaceholder(width: 200, height: 16, color: Colors.white24),
      ],
    );
  }

  Widget _buildBody() {
    if (_status == DashboardStateStatus.loading || _status == DashboardStateStatus.initial) {
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             GridView.count(
               shrinkWrap: true,
               physics: const NeverScrollableScrollPhysics(),
               crossAxisCount: 2,
               mainAxisSpacing: 10,
               crossAxisSpacing: 10,
               childAspectRatio: 1.34,
               children: List.generate(4, (index) => const PulsePlaceholder(width: double.infinity, height: double.infinity, borderRadius: 18, color: Colors.black12)),
             ),
             const SizedBox(height: 18),
             const PulsePlaceholder(width: 150, height: 24, color: Colors.black12),
             const SizedBox(height: 12),
             Row(
               children: const [
                 Expanded(child: PulsePlaceholder(width: double.infinity, height: 104, borderRadius: 18, color: Colors.black12)),
                 SizedBox(width: 12),
                 Expanded(child: PulsePlaceholder(width: double.infinity, height: 104, borderRadius: 18, color: Colors.black12)),
                 SizedBox(width: 12),
                 Expanded(child: PulsePlaceholder(width: double.infinity, height: 104, borderRadius: 18, color: Colors.black12)),
               ],
             ),
             const SizedBox(height: 22),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: const [
                 PulsePlaceholder(width: 200, height: 24, color: Colors.black12),
                 PulsePlaceholder(width: 60, height: 20, color: Colors.black12),
               ],
             ),
             const SizedBox(height: 14),
             const PulsePlaceholder(width: double.infinity, height: 160, borderRadius: 18, color: Colors.black12),
             const SizedBox(height: 16),
             const PulsePlaceholder(width: double.infinity, height: 160, borderRadius: 18, color: Colors.black12),
          ],
        ),
      );
    }

    if (_status == DashboardStateStatus.error) {
      return CustomScrollView(
        slivers: [
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Unable to load dashboard data.',
                    style: TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => _loadDashboardData(),
                    child: const Text('Try Again'),
                  )
                ],
              ),
            ),
          )
        ],
      );
    }

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _twoColumnStats(),
          const SizedBox(height: 18),
          _sectionTitle('Completed Visits'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _quickActionCard(
                  'Queue',
                  Icons.groups_rounded,
                  true,
                  onTap: () => _safeNavigate(null), // No route yet
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _quickActionCard(
                  'Patients',
                  Icons.person_outline_rounded,
                  false,
                  onTap: () => _safeNavigate(RouteNames.patientsList),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _quickActionCard(
                  'Reports',
                  Icons.bar_chart_rounded,
                  false,
                  onTap: () => _safeNavigate(RouteNames.reports),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Today\'s Appointments',
                style: AppTextStyles.title.copyWith(
                  color: const Color(0xFF1F2937),
                  fontWeight: FontWeight.w700,
                ),
              ),
              GestureDetector(
                onTap: () => _safeNavigate(RouteNames.appointments),
                behavior: HitTestBehavior.opaque,
                child: Text(
                  'View All',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.deepTeal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (_appointments.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text(
                'No appointments for today.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF6B7280)),
              ),
            )
          else
            ..._appointments.map((appointment) {
              String ctaText = 'Start Consultation';
              if (appointment.status == 'In Consultation') {
                ctaText = 'Complete Consultation';
              } else if (appointment.status == 'Completed') {
                ctaText = 'Completed';
              }

              final currentStatusAtRender = appointment.status;

              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _appointmentCard(
                  initials: appointment.patientInitials,
                  name: appointment.patientName,
                  type: appointment.type,
                  queue: appointment.queueNumber,
                  status: appointment.status,
                  statusColor: appointment.status == 'Waiting'
                      ? const Color(0xFFF3B277)
                      : (appointment.status == 'Completed' ? const Color(0xFF2EB470) : AppColors.deepTeal),
                  time: appointment.time,
                  timeLabel: 'Time',
                  cta: ctaText,
                  isCompleted: appointment.status == 'Completed',
                  onCtaPressed: () {
                    if (currentStatusAtRender == 'Waiting' && appointment.status == 'Waiting') {
                      _appointmentsState.updateAppointmentStatus(appointment.id, 'In Consultation');
                    } else if (currentStatusAtRender == 'In Consultation' && appointment.status == 'In Consultation') {
                      _appointmentsState.updateAppointmentStatus(appointment.id, 'Completed');
                    }
                  },
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _twoColumnStats() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.34,
      children: [
        _statCard(
          count: '${_appointments.length}',
          label: 'Today\'s Appointments',
          icon: Icons.calendar_today_rounded,
          iconBackground: const Color(0xFFD8F1FA),
          iconColor: AppColors.deepTeal,
        ),
        _statCard(
          count: '$_waitingCount',
          label: 'Waiting',
          icon: Icons.hourglass_top_rounded,
          iconBackground: const Color(0xFFF5E6E1),
          iconColor: const Color(0xFFB68150),
        ),
        _statCard(
          count: '$_completedCount',
          label: 'Completed Visits',
          icon: Icons.check_rounded,
          iconBackground: const Color(0xFFDFF5E3),
          iconColor: const Color(0xFF2EB470),
        ),
        _statCard(
          count: '$_inConsultationCount',
          label: 'In Consultation',
          icon: Icons.medical_services_rounded,
          iconBackground: const Color(0xFFFDE5E3),
          iconColor: const Color(0xFFEA6B58),
        ),
      ],
    );
  }

  Widget _statCard({
    required String count,
    required String label,
    required IconData icon,
    required Color iconBackground,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            count,
            style: AppTextStyles.headline.copyWith(
              color: const Color(0xFF0A8E9C),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.body.copyWith(
                color: const Color(0xFF6B7280),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.title.copyWith(
        color: const Color(0xFF1F2937),
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _quickActionCard(String label, IconData icon, bool active, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        height: 104,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 7,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 30,
              color: active ? AppColors.deepTeal : const Color(0xFF7A8A98),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.body.copyWith(
                color: active ? AppColors.deepTeal : const Color(0xFF5B6570),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _appointmentCard({
    required String initials,
    required String name,
    required String type,
    required String queue,
    required String status,
    required Color statusColor,
    required String time,
    required String timeLabel,
    required String cta,
    required bool isCompleted,
    required VoidCallback onCtaPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 7,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: const BoxDecoration(
                  color: Color(0xFF7DB9E6),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: AppTextStyles.title.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: AppTextStyles.title.copyWith(
                        color: const Color(0xFF1F2937),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      type,
                      style: AppTextStyles.body.copyWith(
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 46,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFDDF2FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  queue,
                  style: AppTextStyles.title.copyWith(
                    color: AppColors.deepTeal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  status,
                  style: AppTextStyles.body.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  timeLabel,
                  style: AppTextStyles.caption.copyWith(
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ),
              Text(
                time,
                style: AppTextStyles.body.copyWith(
                  color: const Color(0xFF6B7280),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: isCompleted ? null : onCtaPressed,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: isCompleted ? const Color(0xFFE5E7EB) : const Color(0xFF2BAFC7),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(
                cta,
                style: AppTextStyles.title.copyWith(
                  color: isCompleted ? const Color(0xFF9CA3AF) : Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomNav(BuildContext context) {
    final items = [
      _BottomNavItem(
        icon: Icons.home_rounded,
        label: 'Home',
        active: true,
        route: RouteNames.home,
      ),
      _BottomNavItem(
        icon: Icons.calendar_month_rounded,
        label: 'Appointments',
        active: false,
        route: RouteNames.appointments,
      ),
      _BottomNavItem(
        icon: Icons.people_alt_rounded,
        label: 'Patients',
        active: false,
        route: RouteNames.patientsList,
      ),
      _BottomNavItem(
        icon: Icons.bar_chart_rounded,
        label: 'Reports',
        active: false,
        route: RouteNames.reports,
      ),
      _BottomNavItem(
        icon: Icons.person_rounded,
        label: 'Profile',
        active: false,
        route: RouteNames.doctorProfile,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x20000000),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: items
            .map(
              (item) => Expanded(
                child: GestureDetector(
                  onTap: () {
                    if (!item.active) {
                      context.go(item.route);
                    }
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        color: item.active
                            ? AppColors.deepTeal
                            : const Color(0xFF7A8A98),
                        size: 28,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.caption.copyWith(
                          color: item.active
                              ? AppColors.deepTeal
                              : const Color(0xFF7A8A98),
                          fontWeight: item.active
                              ? FontWeight.w700
                              : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _BottomNavItem {
  final IconData icon;
  final String label;
  final bool active;
  final String route;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.route,
  });
}

class PulsePlaceholder extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  final Color color;

  const PulsePlaceholder({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
    required this.color,
  });

  @override
  State<PulsePlaceholder> createState() => _PulsePlaceholderState();
}

class _PulsePlaceholderState extends State<PulsePlaceholder> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      ),
    );
  }
}
