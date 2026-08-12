import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../routing/route_names.dart';
import '../../../../../core/widgets/empty_state.dart';

import '../../../../../core/models/appointment_model.dart';
import '../../../../../core/state/appointments_state.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  final AppointmentsState _appointmentsState = AppointmentsState();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _appointmentsState.addListener(_onAppointmentsChanged);
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (mounted && _searchQuery != _searchController.text) {
        setState(() {
          _searchQuery = _searchController.text;
        });
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _appointmentsState.removeListener(_onAppointmentsChanged);
    super.dispose();
  }

  void _onAppointmentsChanged() {
    if (mounted) setState(() {});
  }

  bool _matchesSearch(Appointment a) {
    if (_searchQuery.trim().isEmpty) return true;
    final q = _searchQuery.toLowerCase();
    return a.patientName.toLowerCase().contains(q) ||
           a.queueNumber.toLowerCase().contains(q);
  }

  List<Appointment> get _todayAppointments {
    final now = DateTime.now();
    return _appointmentsState.allAppointments.where((a) =>
        a.date.year == now.year &&
        a.date.month == now.month &&
        a.date.day == now.day &&
        _matchesSearch(a)).toList();
  }

  List<Appointment> get _tomorrowAppointments {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return _appointmentsState.allAppointments.where((a) =>
        a.date.year == tomorrow.year &&
        a.date.month == tomorrow.month &&
        a.date.day == tomorrow.day &&
        _matchesSearch(a)).toList();
  }

  List<Appointment> get _weekAppointments {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final nextWeek = today.add(const Duration(days: 6));
    return _appointmentsState.allAppointments.where((a) {
      final aDate = DateTime(a.date.year, a.date.month, a.date.day);
      final inRange = (aDate.isAtSameMomentAs(today) || aDate.isAfter(today)) &&
                      (aDate.isAtSameMomentAs(nextWeek) || aDate.isBefore(nextWeek));
      return inRange && _matchesSearch(a);
    }).toList();
  }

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
                      items: _todayAppointments,
                      emptyMessage: 'No appointments today.',
                    ),
                    _appointmentsTab(
                      items: _tomorrowAppointments,
                      emptyMessage: 'No appointments tomorrow.',
                    ),
                    _appointmentsTab(
                      items: _weekAppointments,
                      emptyMessage: 'No appointments this week.',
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

  Widget _appointmentsTab({required List<Appointment> items, required String emptyMessage}) {
    Widget content;
    if (_appointmentsState.isLoading) {
      content = ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: 4,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 110,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          );
        },
      );
    } else if (_appointmentsState.hasError) {
      content = Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Unable to load appointments.',
              style: AppTextStyles.subtitle.copyWith(color: const Color(0xFF6B7280)),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.deepTeal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => _appointmentsState.refreshAppointments(),
              child: const Text('Try Again', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      );
    } else if (items.isEmpty) {
      content = EmptyState(
        message: _searchQuery.trim().isNotEmpty ? 'No appointments found.' : emptyMessage,
        icon: const Icon(Icons.calendar_today, size: 48, color: Color(0xFF7A8A98)),
      );
    } else {
      content = RefreshIndicator(
        onRefresh: () => _appointmentsState.refreshAppointments(),
        color: AppColors.deepTeal,
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final item = items[index];
            return _appointmentCard(item);
          },
        ),
      );
    }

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
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search for a Patient...',
                      hintStyle: AppTextStyles.body.copyWith(
                        color: const Color(0xFF7A8A98),
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: AppTextStyles.body,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(child: content),
      ],
    );
  }

  Widget _appointmentCard(Appointment item) {
    Color statusColor;
    Color statusBg;
    if (item.status == 'Waiting') {
      statusColor = const Color(0xFFE29B4F);
      statusBg = const Color(0xFFF7E3D1);
    } else if (item.status == 'In Consultation') {
      statusColor = const Color(0xFF1B7AC6);
      statusBg = const Color(0xFFDAF0FF);
    } else { // Completed
      statusColor = const Color(0xFF3BA87A);
      statusBg = const Color(0xFFE0F8EC);
    }

    final isPaid = item.paymentStatus == 'Paid';
    final secondaryBadgeColor = isPaid ? const Color(0xFF8AD9A5) : const Color(0xFFE17C7C);
    final secondaryBadgeBg = isPaid ? const Color(0xFFE9F8ED) : const Color(0xFFFCE7E7);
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
                item.patientInitials,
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
                  item.patientName,
                  style: AppTextStyles.title.copyWith(
                    color: const Color(0xFF1F2937),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.type} • ${item.time}',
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
                        color: statusBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        item.status,
                        style: AppTextStyles.body.copyWith(
                          color: statusColor,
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
                        color: secondaryBadgeBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        item.paymentStatus,
                        style: AppTextStyles.body.copyWith(
                          color: secondaryBadgeColor,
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
                    item.queueNumber,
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
