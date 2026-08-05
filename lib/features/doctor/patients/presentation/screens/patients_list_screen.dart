import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../routing/route_names.dart';

class PatientsListScreen extends StatelessWidget {
  const PatientsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
              color: const Color(0xFF5AC0CA),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Patients',
                    style: AppTextStyles.headline.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '6 Registered Patients',
                    style: AppTextStyles.subtitle.copyWith(
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFBFE6ED)),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.search,
                      color: Color(0xFF7A8A98),
                      size: 24,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Search for a Patient..',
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
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Recent Patients',
                      style: AppTextStyles.title.copyWith(
                        color: const Color(0xFF1F2937),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: const [
                          _PatientListItem(
                            initials: 'NA',
                            name: 'Nour Ahmed',
                            meta: '42 Year • Female',
                            id: '01100230990',
                            visits: '12 Visits',
                            timeLabel: 'Today',
                          ),
                          _PatientListItem(
                            initials: 'FA',
                            name: 'Fatma Ahmed',
                            meta: '25 Year • Female',
                            id: '01100230990',
                            visits: '9 Visits',
                            timeLabel: '3 Days Ago',
                          ),
                          _PatientListItem(
                            initials: 'RA',
                            name: 'Reem Ahmed',
                            meta: '19 Year • Female',
                            id: '01100230980',
                            visits: '7 Visits',
                            timeLabel: '6 Days Ago',
                          ),
                          _PatientListItem(
                            initials: 'AA',
                            name: 'Ali Ahmed',
                            meta: '32 Year • Female',
                            id: '01100230980',
                            visits: '8 Visits',
                            timeLabel: '1 Week Ago',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: const [
                  Expanded(
                    child: _BottomItem(
                      icon: Icons.home_rounded,
                      label: 'Home',
                      route: RouteNames.home,
                    ),
                  ),
                  Expanded(
                    child: _BottomItem(
                      icon: Icons.calendar_month_rounded,
                      label: 'Appointments',
                      route: RouteNames.appointments,
                    ),
                  ),
                  Expanded(
                    child: _BottomItem(
                      icon: Icons.people_alt_rounded,
                      label: 'Patients',
                      active: true,
                      route: RouteNames.patientsList,
                    ),
                  ),
                  Expanded(
                    child: _BottomItem(
                      icon: Icons.bar_chart_rounded,
                      label: 'Reports',
                      route: RouteNames.reports,
                    ),
                  ),
                  Expanded(
                    child: _BottomItem(
                      icon: Icons.person_rounded,
                      label: 'Profile',
                      route: RouteNames.doctorProfile,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PatientListItem extends StatelessWidget {
  final String initials;
  final String name;
  final String meta;
  final String id;
  final String visits;
  final String timeLabel;

  const _PatientListItem({
    required this.initials,
    required this.name,
    required this.meta,
    required this.id,
    required this.visits,
    required this.timeLabel,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push(RouteNames.patientProfile),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(14, 14, 16, 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                color: Color(0xFF67C7CF),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  initials,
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
                    name,
                    style: AppTextStyles.title.copyWith(
                      color: const Color(0xFF1F2937),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    meta,
                    style: AppTextStyles.body.copyWith(
                      color: const Color(0xFF5B6472),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    id,
                    style: AppTextStyles.caption.copyWith(
                      color: const Color(0xFF5B6472),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  visits,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.deepTeal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  timeLabel,
                  style: AppTextStyles.caption.copyWith(
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right,
              color: AppColors.deepTeal,
              size: 26,
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final String route;

  const _BottomItem({
    required this.icon,
    required this.label,
    this.active = false,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!active) {
          context.go(route);
        }
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: active ? AppColors.deepTeal : const Color(0xFF7A8A98),
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.caption.copyWith(
              color: active ? AppColors.deepTeal : const Color(0xFF7A8A98),
              fontWeight: active ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
