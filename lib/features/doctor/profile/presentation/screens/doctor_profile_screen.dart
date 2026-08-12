import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:shimmer/shimmer.dart';
import '../../../../../core/state/profile_state.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/app_logo.dart';
import '../../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../../routing/route_names.dart';

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({super.key});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  final ProfileState _profileState = ProfileState();

  @override
  void initState() {
    super.initState();
    _profileState.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _profileState.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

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
                          _profileState.doctorProfile?.name ?? 'Loading...',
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
                    if (_profileState.isLoading)
                      _buildLoadingState()
                    else if (_profileState.hasError)
                      _buildErrorState()
                    else
                      _buildProfileContent(),
                  ],
                ),
              ),
            ),
            AppBottomNavBar(
              currentIndex: 4,
              items: const [
                NavItemData(icon: Icons.home_rounded, label: 'Home'),
                NavItemData(icon: Icons.calendar_month_rounded, label: 'Appointments'),
                NavItemData(icon: Icons.people_alt_rounded, label: 'Patients'),
                NavItemData(icon: Icons.bar_chart_rounded, label: 'Reports'),
                NavItemData(icon: Icons.person_rounded, label: 'Profile'),
              ],
              onTap: (index) {
                if (index == 4) return;
                switch (index) {
                  case 0:
                    context.go(RouteNames.home);
                    break;
                  case 1:
                    context.go(RouteNames.appointments);
                    break;
                  case 2:
                    context.go(RouteNames.patientsList);
                    break;
                  case 3:
                    context.go(RouteNames.reports);
                    break;
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: [
          Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Unable to load profile data.',
              style: AppTextStyles.body.copyWith(color: Colors.grey[700]),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _profileState.refreshProfile();
              },
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileContent() {
    final doc = _profileState.doctorProfile;
    final clinic = _profileState.clinicInfo;

    if (doc == null || clinic == null) {
      return const SizedBox();
    }

    return Column(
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
                                  doc.name,
                                  style: AppTextStyles.title.copyWith(
                                    color: const Color(0xFF1F2937),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '${doc.title} • ${doc.yearsOfExperience} years of Experience',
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
                            value: clinic.name,
                          ),
                          const SizedBox(height: 10),
                          InfoRow(
                            icon: Icons.location_on_rounded,
                            label: 'Address',
                            value: clinic.address,
                          ),
                          const SizedBox(height: 10),
                          InfoRow(
                            icon: Icons.phone_rounded,
                            label: 'Phone',
                            value: clinic.phone,
                          ),
                          const SizedBox(height: 10),
                          InfoRow(
                            icon: Icons.attach_money_rounded,
                            label: 'Consultation Fee',
                            value: clinic.consultationFee,
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => _showEditClinicDialog(context, clinic),
                              child: Text(
                                'Edit Clinic Information',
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
                            'Working Hours',
                            style: AppTextStyles.title.copyWith(
                              color: const Color(0xFF1F2937),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ..._profileState.workingHours.map((wh) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: WorkHourRow(wh.day, wh.timeRange),
                            );
                          }),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                context.push(RouteNames.clinicWorkingHours);
                              },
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
                          ..._profileState.paymentMethods.map((pm) {
                            return CheckboxListTile(
                              value: pm.isEnabled,
                              onChanged: (value) {
                                if (value == null) return;
                                
                                final activeMethods = _profileState.paymentMethods.where((p) => p.isEnabled).length;
                                if (!value && activeMethods == 1) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('At least one payment method must be selected.'),
                                    ),
                                  );
                                  return;
                                }

                                _profileState.updatePaymentMethod(pm.name, value);
                              },
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                pm.name,
                                style: AppTextStyles.body.copyWith(
                                  color: const Color(0xFF1F2937),
                                ),
                              ),
                              activeColor: AppColors.deepTeal,
                            );
                          }),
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
                            onTap: () {
                              // Language toggle logic or navigation
                            },
                          ),
                          SettingItem(
                            icon: Icons.notifications_none_rounded,
                            label: 'Notifications',
                            trailing: '',
                            onTap: () {
                              // Navigate to notifications route if available
                            },
                          ),
                          SettingItem(
                            icon: Icons.lock_outline_rounded,
                            label: 'Change Password',
                            trailing: '',
                            onTap: () {
                              // Navigate to change password route if available
                            },
                          ),
                          SettingItem(
                            icon: Icons.help_outline_rounded,
                            label: 'Help & Support',
                            trailing: '',
                            onTap: () {
                              // Navigate to support route if available
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => _showLogoutConfirmation(context),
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
    );
  }

  void _showEditClinicDialog(BuildContext context, ClinicInfo clinic) {
    final nameController = TextEditingController(text: clinic.name);
    final addressController = TextEditingController(text: clinic.address);
    final phoneController = TextEditingController(text: clinic.phone);
    final feeController = TextEditingController(text: clinic.consultationFee.replaceAll(RegExp(r'[^0-9.]'), ''));
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Edit Clinic Information',
            style: AppTextStyles.title.copyWith(fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Clinic Name', border: OutlineInputBorder()),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) return 'Cannot be empty';
                      if (!RegExp(r'^[\u0600-\u06FFa-zA-Z0-9\s.,!?-]+$').hasMatch(val.trim())) return 'Invalid name format';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: addressController,
                    decoration: const InputDecoration(labelText: 'Address', border: OutlineInputBorder()),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) return 'Cannot be empty';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: phoneController,
                    decoration: const InputDecoration(labelText: 'Phone', border: OutlineInputBorder()),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) return 'Cannot be empty';
                      if (!RegExp(r'^(010|011|012|015)[0-9]{8}$').hasMatch(val.trim())) return 'Invalid phone number';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: feeController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Consultation Fee', border: OutlineInputBorder()),
                    validator: (val) {
                      if (val == null || val.trim().isEmpty) return 'Cannot be empty';
                      final fee = double.tryParse(val.trim());
                      if (fee == null || fee <= 0) return 'Invalid fee amount';
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  _profileState.updateClinicInfo(
                    nameController.text.trim(),
                    addressController.text.trim(),
                    phoneController.text.trim(),
                    '${feeController.text.trim()} EGP',
                  );
                  Navigator.pop(context);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Log Out',
            style: AppTextStyles.title.copyWith(fontWeight: FontWeight.w700),
          ),
          content: Text(
            'Are you sure you want to log out?',
            style: AppTextStyles.body,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
                // GoRouter's go() replaces the navigation stack
                context.go(RouteNames.login);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEE6A83),
                foregroundColor: Colors.white,
              ),
              child: const Text('Log Out'),
            ),
          ],
        );
      },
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
  final VoidCallback? onTap;

  const SettingItem({
    super.key,
    required this.icon,
    required this.label,
    required this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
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
    ),
    );
  }
}
