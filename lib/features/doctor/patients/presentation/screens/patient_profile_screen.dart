import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/state/patients_state.dart';
import '../../../../../core/state/appointments_state.dart';
import '../../../../../core/models/patient_model.dart';
import '../../../../../core/models/appointment_model.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../routing/route_names.dart';

class PatientProfileScreen extends StatefulWidget {
  final String? patientId;

  const PatientProfileScreen({super.key, this.patientId});

  @override
  State<PatientProfileScreen> createState() => _PatientProfileScreenState();
}

class _PatientProfileScreenState extends State<PatientProfileScreen> {
  final _appointmentsState = AppointmentsState();
  final _patientsState = PatientsState();

  @override
  void initState() {
    super.initState();
    _appointmentsState.addListener(_onStateChanged);
    _patientsState.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _appointmentsState.removeListener(_onStateChanged);
    _patientsState.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  Appointment? _currentAppointment(String pId) {
    final now = DateTime.now();
    try {
      return _appointmentsState.allAppointments.firstWhere(
        (a) => a.patientId == pId &&
               a.date.year == now.year &&
               a.date.month == now.month &&
               a.date.day == now.day
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_patientsState.isLoading) {
      return Scaffold(
        backgroundColor: const Color(0xFFF2F2F2),
        body: SafeArea(
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Column(
              children: [
                Container(height: 72, color: Colors.white),
                const SizedBox(height: 16),
                Container(
                  height: 120,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (_patientsState.hasError) {
      return Scaffold(
        backgroundColor: const Color(0xFFF2F2F2),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Unable to load patient profile.',
                style: AppTextStyles.subtitle.copyWith(color: const Color(0xFF6B7280)),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.deepTeal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _patientsState.refreshPatients(),
                child: const Text('Try Again', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      );
    }

    final patient = _patientsState.getPatientById(widget.patientId ?? '');
    if (patient == null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF2F2F2),
        body: Center(
          child: Text(
            'Patient not found.',
            style: AppTextStyles.subtitle.copyWith(color: const Color(0xFF6B7280)),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
              color: const Color(0xFF5AC0CA),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Patient Profile',
                    style: AppTextStyles.headline.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    onPressed: () => context.go(RouteNames.patientsList),
                    icon: const Icon(
                      Icons.chevron_right,
                      color: Colors.white,
                      size: 30,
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
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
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
                                patient.initials ?? '??',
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
                                  patient.name ?? 'Unknown',
                                  style: AppTextStyles.title.copyWith(
                                    color: const Color(0xFF1F2937),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '${patient.age ?? '-'} Year • ${patient.gender ?? 'Unknown'}',
                                  style: AppTextStyles.body.copyWith(
                                    color: const Color(0xFF5B6472),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  patient.phone ?? 'No phone',
                                  style: AppTextStyles.caption.copyWith(
                                    color: const Color(0xFF5B6472),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: InfoTile(
                            label: 'Allergy',
                            value: patient.allergy ?? 'None',
                            valueColor: const Color(0xFF1D7A9B),
                            valueBg: const Color(0xFFEAF8FA),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: InfoTile(
                            label: 'Blood Type',
                            value: patient.bloodType ?? 'Unknown',
                            valueColor: const Color(0xFF1D7A9B),
                            valueBg: const Color(0xFFEAF8FA),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: InfoTile(
                            label: 'Visits',
                            value: '${patient.visitCount ?? 0}',
                            valueColor: const Color(0xFF1D7A9B),
                            valueBg: const Color(0xFFEAF8FA),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    _buildActionButton(patient),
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

  Widget _buildActionButton(Patient patient) {
    final appointment = _currentAppointment(patient.id);

    if (appointment == null) {
      return SizedBox(
        width: double.infinity,
        height: 54,
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFE5E7EB),
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: Text(
            'No Appointment Today',
            style: AppTextStyles.title.copyWith(
              color: const Color(0xFF9CA3AF),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
    }

    String ctaText = 'Start Consultation';
    bool isCompleted = false;

    if (appointment.status == 'In Consultation') {
      ctaText = 'Complete Consultation';
    } else if (appointment.status == 'Completed') {
      ctaText = 'Completed';
      isCompleted = true;
    }

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: isCompleted ? null : () {
          if (appointment.status == 'Waiting') {
            _appointmentsState.updateAppointmentStatus(appointment.id, 'In Consultation');
          } else if (appointment.status == 'In Consultation') {
            _appointmentsState.updateAppointmentStatus(appointment.id, 'Completed');
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isCompleted ? const Color(0xFFE5E7EB) : const Color(0xFF0B8FA3),
          foregroundColor: isCompleted ? const Color(0xFF9CA3AF) : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          ctaText,
          style: AppTextStyles.title.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  final Color valueBg;

  const InfoTile({
    super.key,
    required this.label,
    required this.value,
    required this.valueColor,
    required this.valueBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: valueBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              value,
              style: AppTextStyles.title.copyWith(
                color: valueColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTextStyles.body.copyWith(color: const Color(0xFF4B5563)),
          ),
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
