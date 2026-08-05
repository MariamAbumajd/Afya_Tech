import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/app_logo.dart';
import '../../../../../routing/route_names.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
              color: const Color(0xFF5AC0CA),
              child: Row(
                children: [
                  const AppLogo(size: 46, padding: EdgeInsets.all(6)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back ,',
                          style: AppTextStyles.subtitle.copyWith(
                            color: Colors.white.withValues(alpha: 0.92),
                          ),
                        ),
                        Text(
                          'Dr. Ahmed Ali',
                          style: AppTextStyles.headline.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.notifications_none_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF8FA),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.person_rounded,
                              color: AppColors.deepTeal,
                              size: 32,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dr. Ahmed Ali',
                                  style: AppTextStyles.title.copyWith(
                                    color: const Color(0xFF1F2937),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'Clinic Doctor • 8 years of Experience',
                                  style: AppTextStyles.body.copyWith(
                                    color: const Color(0xFF5B6472),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Clinic Information',
                            style: AppTextStyles.title.copyWith(
                              color: const Color(0xFF1F2937),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          InfoRow(
                            icon: Icons.home_rounded,
                            label: 'Clinic Name',
                            value: 'Dr. Ahmed\'s Clinic - Nasr City',
                          ),
                          const SizedBox(height: 10),
                          InfoRow(
                            icon: Icons.location_on_rounded,
                            label: 'Address',
                            value: 'Naser City, Cairo',
                          ),
                          const SizedBox(height: 10),
                          InfoRow(
                            icon: Icons.phone_rounded,
                            label: 'Phone',
                            value: '01100230990',
                          ),
                          const SizedBox(height: 10),
                          InfoRow(
                            icon: Icons.attach_money_rounded,
                            label: 'Consultation Fee',
                            value: '200 EGP',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Working Hours',
                            style: AppTextStyles.title.copyWith(
                              color: const Color(0xFF1F2937),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          WorkHourRow('Saturday', '9:00 AM - 2:00 PM'),
                          WorkHourRow('Sunday', '9:00 AM - 2:00 PM'),
                          WorkHourRow('Monday', '9:00 AM - 2:00 PM'),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: Text(
                                'Edit Working Hours',
                                style: AppTextStyles.body.copyWith(
                                  color: AppColors.deepTeal,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Payment Methods',
                            style: AppTextStyles.title.copyWith(
                              color: const Color(0xFF1F2937),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          CheckboxListTile(
                            value: true,
                            onChanged: (_) {},
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              'Cash',
                              style: AppTextStyles.body.copyWith(
                                color: const Color(0xFF1F2937),
                              ),
                            ),
                            activeColor: AppColors.deepTeal,
                          ),
                          CheckboxListTile(
                            value: false,
                            onChanged: (_) {},
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              'Electronic Payment',
                              style: AppTextStyles.body.copyWith(
                                color: const Color(0xFF1F2937),
                              ),
                            ),
                            activeColor: AppColors.deepTeal,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SettingItem(
                            icon: Icons.language_rounded,
                            label: 'Language',
                            trailing: 'EN',
                          ),
                          SettingItem(
                            icon: Icons.notifications_none_rounded,
                            label: 'Notifications',
                            trailing: '',
                          ),
                          SettingItem(
                            icon: Icons.lock_outline_rounded,
                            label: 'Change Password',
                            trailing: '',
                          ),
                          SettingItem(
                            icon: Icons.help_outline_rounded,
                            label: 'Help & Support',
                            trailing: '',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => context.go(RouteNames.login),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEE6A83),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'Log Out',
                          style: AppTextStyles.title.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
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
                      active: true,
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

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.deepTeal, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.caption.copyWith(
                  color: const Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTextStyles.body.copyWith(
                  color: const Color(0xFF1F2937),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class WorkHourRow extends StatelessWidget {
  final String day;
  final String hours;

  const WorkHourRow(this.day, this.hours, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              day,
              style: AppTextStyles.body.copyWith(
                color: const Color(0xFF1F2937),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            hours,
            style: AppTextStyles.body.copyWith(color: const Color(0xFF5B6472)),
          ),
        ],
      ),
    );
  }
}

class SettingItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String trailing;

  const SettingItem({
    super.key,
    required this.icon,
    required this.label,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: AppColors.deepTeal, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.body.copyWith(
                color: const Color(0xFF1F2937),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (trailing.isNotEmpty)
            Text(
              trailing,
              style: AppTextStyles.body.copyWith(
                color: AppColors.deepTeal,
                fontWeight: FontWeight.w700,
              ),
            )
          else
            const Icon(Icons.chevron_right, color: AppColors.deepTeal),
        ],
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
