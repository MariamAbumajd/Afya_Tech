import 'package:flutter/foundation.dart';
import 'appointments_state.dart';
import 'patients_state.dart';

class ChartDataPoint {
  final String day;
  final double amount;
  
  ChartDataPoint({required this.day, required this.amount});
}

class RevenueData {
  final String todayRevenue;
  final String weekRevenue;
  final String monthRevenue;
  final String todayAverage;
  final String todayRevenueChange;
  final String paidAppointments;
  final String currentMonthName;
  final List<ChartDataPoint> weeklyChartData;

  RevenueData({
    required this.todayRevenue,
    required this.weekRevenue,
    required this.monthRevenue,
    required this.todayAverage,
    required this.todayRevenueChange,
    required this.paidAppointments,
    required this.currentMonthName,
    required this.weeklyChartData,
  });
}

class PatientsData {
  final String todayPatients;
  final String weekPatients;
  final String totalPatients;
  final String newPatients;
  final String todayPatientsChange;
  final List<ChartDataPoint> weeklyChartData;

  PatientsData({
    required this.todayPatients,
    required this.weekPatients,
    required this.totalPatients,
    required this.newPatients,
    required this.todayPatientsChange,
    required this.weeklyChartData,
  });
}

class AppointmentsData {
  final String todayAppointments;
  final String completedAppointments;
  final String waitingAppointments;
  final String inConsultationAppointments;
  final int completedCount;
  final int waitingCount;
  final int inConsultationCount;
  
  AppointmentsData({
    required this.todayAppointments,
    required this.completedAppointments,
    required this.waitingAppointments,
    required this.inConsultationAppointments,
    required this.completedCount,
    required this.waitingCount,
    required this.inConsultationCount,
  });
}

class ReportsState extends ChangeNotifier {
  static final ReportsState _instance = ReportsState._internal();
  factory ReportsState() => _instance;

  final _appointmentsState = AppointmentsState();
  final _patientsState = PatientsState();

  ReportsState._internal() {
    _appointmentsState.addListener(_calculateData);
    _patientsState.addListener(_calculateData);
    loadReports();
  }

  bool isLoading = false;
  bool hasError = false;

  RevenueData? revenueData;
  PatientsData? patientsData;
  AppointmentsData? appointmentsData;

  Future<void> loadReports() async {
    isLoading = true;
    hasError = false;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));
      _calculateData();
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      hasError = true;
      notifyListeners();
    }
  }

  Future<void> refreshReports() async {
    return loadReports();
  }

  void _calculateData() {
    final now = DateTime.now();
    final todayAppointments = _appointmentsState.allAppointments.where((a) =>
        a.date.year == now.year &&
        a.date.month == now.month &&
        a.date.day == now.day);

    final completed = todayAppointments.where((a) => a.status == 'Completed').length;
    final waiting = todayAppointments.where((a) => a.status == 'Waiting').length;
    final inConsultation = todayAppointments.where((a) => a.status == 'In Consultation').length;
    final totalTodayApps = todayAppointments.length;

    appointmentsData = AppointmentsData(
      todayAppointments: totalTodayApps.toString(),
      completedAppointments: completed.toString(),
      waitingAppointments: waiting.toString(),
      inConsultationAppointments: inConsultation.toString(),
      completedCount: completed,
      waitingCount: waiting,
      inConsultationCount: inConsultation,
    );

    final totalPatients = _patientsState.allPatients.length;
    // Just mock calculations for now but based on the length
    patientsData = PatientsData(
      todayPatients: '${totalPatients > 0 ? 6 : 0}',
      weekPatients: '${totalPatients * 12}',
      totalPatients: totalPatients.toString(),
      newPatients: '14',
      todayPatientsChange: '+2 from Yesterday',
      weeklyChartData: [
        ChartDataPoint(day: 'Sat', amount: 4.0),
        ChartDataPoint(day: 'Sun', amount: 6.0),
        ChartDataPoint(day: 'Mon', amount: 5.0),
        ChartDataPoint(day: 'Tue', amount: 7.0),
        ChartDataPoint(day: 'Wed', amount: 3.0),
        ChartDataPoint(day: 'Thu', amount: 4.5),
        ChartDataPoint(day: 'Fri', amount: 2.8),
      ],
    );

    final paidApps = todayAppointments.where((a) => a.paymentStatus == 'Paid').length;
    revenueData = RevenueData(
      todayRevenue: '${paidApps * 500}',
      weekRevenue: '10.5 k',
      monthRevenue: '158',
      todayAverage: '1,500',
      todayRevenueChange: '+20% from Yesterday',
      paidAppointments: '$paidApps Paid Today',
      currentMonthName: 'July 2026',
      weeklyChartData: [
        ChartDataPoint(day: 'Sat', amount: 5.0),
        ChartDataPoint(day: 'Sun', amount: 4.0),
        ChartDataPoint(day: 'Mon', amount: 6.0),
        ChartDataPoint(day: 'Tue', amount: 4.5),
        ChartDataPoint(day: 'Wed', amount: 5.5),
        ChartDataPoint(day: 'Thu', amount: 5.6),
        ChartDataPoint(day: 'Fri', amount: 3.2),
      ],
    );

    notifyListeners();
  }
}
