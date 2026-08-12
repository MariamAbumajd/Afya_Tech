import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/state/reports_state.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../routing/route_names.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final _reportsState = ReportsState();

  @override
  void initState() {
    super.initState();
    _reportsState.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    _reportsState.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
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
                      'Reports',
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
                        labelColor: const Color(0xFF0B7F8F),
                        unselectedLabelColor: Colors.white,
                        labelStyle: AppTextStyles.title.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        unselectedLabelStyle: AppTextStyles.title.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        tabs: const [
                          Tab(text: 'Revenue'),
                          Tab(text: 'Patients'),
                          Tab(text: 'Appointments'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _buildBody(),
              ),
              _bottomNav(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return RefreshIndicator(
      onRefresh: () => _reportsState.refreshReports(),
      color: AppColors.deepTeal,
      child: TabBarView(
        children: [
          _tabWrapper(
            isEmpty: _reportsState.revenueData == null,
            emptyMsg: 'No revenue data available.',
            childBuilder: () => _revenueTab(),
          ),
          _tabWrapper(
            isEmpty: _reportsState.patientsData == null,
            emptyMsg: 'No patient data available.',
            childBuilder: () => _patientsTab(),
          ),
          _tabWrapper(
            isEmpty: _reportsState.appointmentsData == null,
            emptyMsg: 'No appointment data available.',
            childBuilder: () => _appointmentsTab(),
          ),
        ],
      ),
    );
  }

  Widget _tabWrapper({
    required bool isEmpty,
    required String emptyMsg,
    required Widget Function() childBuilder,
  }) {
    if (_reportsState.isLoading) {
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: Container(height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)))),
                    const SizedBox(width: 14),
                    Expanded(child: Container(height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)))),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(child: Container(height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)))),
                    const SizedBox(width: 14),
                    Expanded(child: Container(height: 120, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)))),
                  ],
                ),
                const SizedBox(height: 24),
                Container(height: 280, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18))),
              ],
            ),
          ),
        ),
      );
    }

    if (_reportsState.hasError) {
      return LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            height: constraints.maxHeight,
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Unable to load reports.',
                  style: AppTextStyles.subtitle.copyWith(color: const Color(0xFF6B7280)),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.deepTeal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => _reportsState.refreshReports(),
                  child: const Text('Try Again', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (isEmpty) {
      return LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            height: constraints.maxHeight,
            alignment: Alignment.center,
            child: Text(
              emptyMsg,
              style: AppTextStyles.subtitle.copyWith(color: const Color(0xFF6B7280)),
            ),
          ),
        ),
      );
    }

    return childBuilder();
  }

  Widget _revenueTab() {
    final rev = _reportsState.revenueData!;
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _reportCard(
                    title: rev.todayRevenue,
                    subtitle: 'Today\'s Revenue',
                    unit: 'EGP',
                    icon: Icons.attach_money_rounded,
                    iconColor: const Color(0xFF0B7F8F),
                    badge: rev.todayRevenueChange,
                    badgeBg: const Color(0xFF1C90C8),
                    badgeTextColor: Colors.white,
                    hasBadge: true,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _reportCard(
                    title: rev.weekRevenue,
                    subtitle: 'Week\'s Revenue',
                    unit: '',
                    icon: Icons.bar_chart_rounded,
                    iconColor: const Color(0xFF0B7F8F),
                    badge: rev.paidAppointments,
                    badgeBg: const Color(0xFFE7F7EF),
                    badgeTextColor: const Color(0xFF19A06A),
                    hasBadge: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _reportCard(
                    title: rev.monthRevenue,
                    subtitle: 'Month\'s Revenue',
                    unit: '',
                    icon: Icons.receipt_long_rounded,
                    iconColor: const Color(0xFF0B7F8F),
                    badge: rev.currentMonthName,
                    badgeBg: const Color(0xFFF4D2B8),
                    badgeTextColor: const Color(0xFF8B5A2B),
                    hasBadge: true,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _reportCard(
                    title: rev.todayAverage,
                    subtitle: 'Today\'s Average',
                    unit: '',
                    icon: Icons.bar_chart_rounded,
                    iconColor: const Color(0xFF0B7F8F),
                    badge: 'EGP/day',
                    badgeBg: const Color(0xFFE8E2F2),
                    badgeTextColor: const Color(0xFF7B59B1),
                    hasBadge: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Week\'s Revenue',
              style: AppTextStyles.title.copyWith(
                color: const Color(0xFF1F2937),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _buildBarChart(rev.weeklyChartData, 280),
          ],
        ),
      ),
    );
  }

  Widget _patientsTab() {
    final pat = _reportsState.patientsData!;
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _reportCard(
                    title: pat.todayPatients,
                    subtitle: 'Today\'s Patients',
                    unit: '',
                    icon: Icons.people_alt_rounded,
                    iconColor: const Color(0xFF0B7F8F),
                    badge: pat.todayPatientsChange,
                    badgeBg: const Color(0xFF1C90C8),
                    badgeTextColor: Colors.white,
                    hasBadge: true,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _reportCard(
                    title: '70',
                    subtitle: 'Week\'s Patients',
                    unit: '',
                    icon: Icons.calendar_today_rounded,
                    iconColor: const Color(0xFF0B7F8F),
                    badge: 'This Week',
                    badgeBg: const Color(0xFFE7F7EF),
                    badgeTextColor: const Color(0xFF19A06A),
                    hasBadge: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _reportCard(
                    title: pat.totalPatients,
                    subtitle: 'Total Patients',
                    unit: '',
                    icon: Icons.people_rounded,
                    iconColor: const Color(0xFF0B7F8F),
                    badge: 'Registered',
                    badgeBg: const Color(0xFFF1D7B0),
                    badgeTextColor: const Color(0xFFB86A1C),
                    hasBadge: true,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _reportCard(
                    title: pat.newPatients,
                    subtitle: 'New Patients',
                    unit: '',
                    icon: Icons.star_rounded,
                    iconColor: const Color(0xFFE08A37),
                    badge: 'This Month',
                    badgeBg: const Color(0xFFEDE2F3),
                    badgeTextColor: const Color(0xFF8E4FA1),
                    hasBadge: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Week\'s Patients',
              style: AppTextStyles.title.copyWith(
                color: const Color(0xFF1F2937),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            _buildBarChart(pat.weeklyChartData, 290),
          ],
        ),
      ),
    );
  }

  Widget _appointmentsTab() {
    final apt = _reportsState.appointmentsData!;
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _reportCard(
                    title: apt.todayAppointments,
                    subtitle: 'Today\'s Appointments',
                    unit: '',
                    icon: Icons.calendar_today_rounded,
                    iconColor: const Color(0xFF0B7F8F),
                    badge: 'Total',
                    badgeBg: const Color(0xFF8ED8F0),
                    badgeTextColor: const Color(0xFF146D84),
                    hasBadge: true,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _reportCard(
                    title: apt.completedAppointments,
                    subtitle: 'Completed',
                    unit: '',
                    icon: Icons.check_rounded,
                    iconColor: const Color(0xFF2AA26B),
                    badge: 'Consultation Completed',
                    badgeBg: const Color(0xFFE9F8EE),
                    badgeTextColor: const Color(0xFF2AA26B),
                    hasBadge: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _reportCard(
                    title: apt.waitingAppointments,
                    subtitle: 'Waiting',
                    unit: '',
                    icon: Icons.hourglass_top_rounded,
                    iconColor: const Color(0xFFE08A37),
                    badge: 'Pending',
                    badgeBg: const Color(0xFFF3D8B1),
                    badgeTextColor: const Color(0xFFB76A03),
                    hasBadge: true,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _reportCard(
                    title: apt.inConsultationAppointments,
                    subtitle: 'In Consultation',
                    unit: '',
                    icon: Icons.medical_services_rounded,
                    iconColor: const Color(0xFF4D78E9),
                    badge: 'Now',
                    badgeBg: const Color(0xFFF0E3FB),
                    badgeTextColor: const Color(0xFF6C4FC0),
                    hasBadge: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Appointment Distribution by Status',
                    style: AppTextStyles.title.copyWith(
                      color: const Color(0xFF1F2937),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Builder(
                    builder: (context) {
                      final counts = [
                        apt.completedCount,
                        apt.waitingCount,
                        apt.inConsultationCount,
                      ];
                      int maxCount = 0;
                      for (final c in counts) {
                        if (c > maxCount) maxCount = c;
                      }
                      
                      final maxDivisor = maxCount > 0 ? maxCount : 1;

                      return Column(
                        children: [
                          _distributionRow(
                            'Completed',
                            apt.completedCount,
                            const Color(0xFF1D9F4B),
                            apt.completedCount / maxDivisor,
                          ),
                          const SizedBox(height: 16),
                          _distributionRow(
                            'Waiting',
                            apt.waitingCount,
                            const Color(0xFFCC7A16),
                            apt.waitingCount / maxDivisor,
                          ),
                          const SizedBox(height: 16),
                          _distributionRow(
                            'In Consultation',
                            apt.inConsultationCount,
                            const Color(0xFF2067DA),
                            apt.inConsultationCount / maxDivisor,
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _reportCard({
    required String title,
    required String subtitle,
    required String unit,
    required IconData icon,
    required Color iconColor,
    required String badge,
    required Color badgeBg,
    required Color badgeTextColor,
    required bool hasBadge,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          title,
                          style: AppTextStyles.headline.copyWith(
                            color: const Color(0xFF1F2937),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (unit.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(left: 6, bottom: 2),
                            child: Text(
                              unit,
                              style: AppTextStyles.caption.copyWith(
                                color: const Color(0xFF7A8A98),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: AppTextStyles.body.copyWith(
                        color: const Color(0xFF4B5563),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF8FA),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (hasBadge)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                badge,
                style: AppTextStyles.caption.copyWith(
                  color: badgeTextColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _distributionRow(
    String label,
    int count,
    Color color,
    double widthRatio,
  ) {
    return Row(
      children: [
        SizedBox(
          width: 42,
          child: Text(
            count.toString(),
            style: AppTextStyles.body.copyWith(
              color: const Color(0xFF1F2937),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutQuad,
                width: widthRatio == 0 ? 4 : 110 * widthRatio,
                height: 16,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const SizedBox(width: 14),
              Flexible(
                child: Text(
                  label,
                  style: AppTextStyles.subtitle.copyWith(
                    color: const Color(0xFF4B5563),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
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
        icon: Icons.calendar_today_rounded,
        label: 'Appointments',
        active: false,
        route: RouteNames.appointments,
      ),
      _BottomNavItem(
        icon: Icons.groups_rounded,
        label: 'Patients',
        active: false,
        route: RouteNames.patientsList,
      ),
      _BottomNavItem(
        icon: Icons.bar_chart_rounded,
        label: 'Reports',
        active: true,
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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

  Widget _buildBarChart(List<ChartDataPoint> data, double height) {
    double maxVal = 0.0;
    for (final val in data) {
      if (val.amount > maxVal) maxVal = val.amount;
    }
    final computedMaxY = maxVal > 0 ? maxVal * 1.2 : 10.0;

    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: computedMaxY,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 24,
                getTitlesWidget: (value, meta) {
                  final idx = value.toInt();
                  final label = (idx >= 0 && idx < data.length) ? data[idx].day : '';
                  return Text(
                    label,
                    style: AppTextStyles.caption.copyWith(
                      color: const Color(0xFF4B5563),
                    ),
                  );
                },
              ),
            ),
          ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          barGroups: [
            for (int i = 0; i < data.length; i++)
              makeBarGroup(i, data[i].amount),
          ],
        ),
      ),
    );
  }

  BarChartGroupData makeBarGroup(int x, double value) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: value,
          width: 18,
          borderRadius: BorderRadius.circular(8),
          color: const Color(0xFF1F9CD7),
        ),
      ],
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
    this.active = false,
    required this.route,
  });
}
