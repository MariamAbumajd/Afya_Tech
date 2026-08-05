import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../routing/route_names.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF3F4F6),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                color: const Color(0xFF67C7CF),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Appointments',
                      style: AppTextStyles.headline.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: TabBar(
                        isScrollable: false,
                        tabAlignment: TabAlignment.fill,
                        indicator: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        dividerColor: Colors.transparent,
                        labelColor: AppColors.deepTeal,
                        unselectedLabelColor: Colors.white,
                        labelStyle: AppTextStyles.body.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        unselectedLabelStyle: AppTextStyles.body.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        tabs: const [
                          Tab(text: 'Today'),
                          Tab(text: 'Tomorrow'),
                          Tab(text: 'Week'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _appointmentsTab(
                      items: const [
                        _AppointmentItem(
                          initials: 'NA',
                          name: 'Nour Ahmed',
                          subtitle: 'Consultation • 8:45 AM',
                          queue: '01',
                          status: 'Completed',
                          statusColor: Color(0xFF3BA87A),
                          statusBg: Color(0xFFE0F8EC),
                          secondaryBadge: 'Paid',
                          secondaryBadgeColor: Color(0xFF8AD9A5),
                          secondaryBadgeBg: Color(0xFFE9F8ED),
                        ),
                        _AppointmentItem(
                          initials: 'FA',
                          name: 'Fatma Ahmed',
                          subtitle: 'Follow-up • 9:00 AM',
                          queue: '02',
                          status: 'In Consultation',
                          statusColor: Color(0xFF1B7AC6),
                          statusBg: Color(0xFFDAF0FF),
                          secondaryBadge: 'Paid',
                          secondaryBadgeColor: Color(0xFF8AD9A5),
                          secondaryBadgeBg: Color(0xFFE9F8ED),
                        ),
                        _AppointmentItem(
                          initials: 'RA',
                          name: 'Reem Ahmed',
                          subtitle: 'Follow-up • 9:45 AM',
                          queue: '03',
                          status: 'Waiting',
                          statusColor: Color(0xFFE29B4F),
                          statusBg: Color(0xFFF7E3D1),
                          secondaryBadge: 'Paid',
                          secondaryBadgeColor: Color(0xFF8AD9A5),
                          secondaryBadgeBg: Color(0xFFE9F8ED),
                        ),
                      ],
                    ),
                    _appointmentsTab(
                      items: const [
                        _AppointmentItem(
                          initials: 'RA',
                          name: 'Reem Ahmed',
                          subtitle: 'Follow-up • 9:45 AM',
                          queue: '01',
                          status: 'Waiting',
                          statusColor: Color(0xFFE29B4F),
                          statusBg: Color(0xFFF7E3D1),
                          secondaryBadge: 'Unpaid',
                          secondaryBadgeColor: Color(0xFFE17C7C),
                          secondaryBadgeBg: Color(0xFFFCE7E7),
                        ),
                        _AppointmentItem(
                          initials: 'AA',
                          name: 'Ali Ahmed',
                          subtitle: 'Follow-up • 10:00 AM',
                          queue: '02',
                          status: 'Waiting',
                          statusColor: Color(0xFFE29B4F),
                          statusBg: Color(0xFFF7E3D1),
                          secondaryBadge: 'Paid',
                          secondaryBadgeColor: Color(0xFF8AD9A5),
                          secondaryBadgeBg: Color(0xFFE9F8ED),
                        ),
                      ],
                    ),
                    _appointmentsTab(
                      items: const [
                        _AppointmentItem(
                          initials: 'NA',
                          name: 'Nour Ahmed',
                          subtitle: 'Consultation • 8:45 AM',
                          queue: '01',
                          status: 'Completed',
                          statusColor: Color(0xFF3BA87A),
                          statusBg: Color(0xFFE0F8EC),
                          secondaryBadge: 'Paid',
                          secondaryBadgeColor: Color(0xFF8AD9A5),
                          secondaryBadgeBg: Color(0xFFE9F8ED),
                        ),
                        _AppointmentItem(
                          initials: 'FA',
                          name: 'Fatma Ahmed',
                          subtitle: 'Follow-up • 9:00 AM',
                          queue: '02',
                          status: 'In Consultation',
                          statusColor: Color(0xFF1B7AC6),
                          statusBg: Color(0xFFDAF0FF),
                          secondaryBadge: 'Paid',
                          secondaryBadgeColor: Color(0xFF8AD9A5),
                          secondaryBadgeBg: Color(0xFFE9F8ED),
                        ),
                        _AppointmentItem(
                          initials: 'RA',
                          name: 'Reem Ahmed',
                          subtitle: 'Follow-up • 9:45 AM',
                          queue: '03',
                          status: 'Waiting',
                          statusColor: Color(0xFFE29B4F),
                          statusBg: Color(0xFFF7E3D1),
                          secondaryBadge: 'Paid',
                          secondaryBadgeColor: Color(0xFF8AD9A5),
                          secondaryBadgeBg: Color(0xFFE9F8ED),
                        ),
                        _AppointmentItem(
                          initials: 'AA',
                          name: 'Ali Ahmed',
                          subtitle: 'Follow-up • 10:00 AM',
                          queue: '04',
                          status: 'Waiting',
                          statusColor: Color(0xFFE29B4F),
                          statusBg: Color(0xFFF7E3D1),
                          secondaryBadge: 'Paid',
                          secondaryBadgeColor: Color(0xFF8AD9A5),
                          secondaryBadgeBg: Color(0xFFE9F8ED),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _bottomNav(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _appointmentsTab({required List<_AppointmentItem> items}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(width: 14),
                const Icon(Icons.search, color: Color(0xFF7A8A98), size: 24),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Search for a Patient...',
                    style: AppTextStyles.body.copyWith(
                      color: const Color(0xFF7A8A98),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = items[index];
              return _appointmentCard(item);
            },
          ),
        ),
      ],
    );
  }

  Widget _appointmentCard(_AppointmentItem item) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFF67C7CF),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                item.initials,
                style: AppTextStyles.title.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: AppTextStyles.title.copyWith(
                    color: const Color(0xFF1F2937),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.subtitle,
                  style: AppTextStyles.body.copyWith(
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: item.statusBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        item.status,
                        style: AppTextStyles.body.copyWith(
                          color: item.statusColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: item.secondaryBadgeBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        item.secondaryBadge,
                        style: AppTextStyles.body.copyWith(
                          color: item.secondaryBadgeColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: 48,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFDAF0FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    item.queue,
                    style: AppTextStyles.title.copyWith(
                      color: AppColors.deepTeal,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Icon(
                Icons.chevron_right,
                color: AppColors.deepTeal,
                size: 26,
              ),
            ],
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
        active: false,
        route: RouteNames.home,
      ),
      _BottomNavItem(
        icon: Icons.calendar_month_rounded,
        label: 'Appointments',
        active: true,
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

class _AppointmentItem {
  final String initials;
  final String name;
  final String subtitle;
  final String queue;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final String secondaryBadge;
  final Color secondaryBadgeColor;
  final Color secondaryBadgeBg;

  const _AppointmentItem({
    required this.initials,
    required this.name,
    required this.subtitle,
    required this.queue,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    required this.secondaryBadge,
    required this.secondaryBadgeColor,
    required this.secondaryBadgeBg,
  });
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
