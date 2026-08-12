import 'package:flutter/foundation.dart';
import '../models/appointment_model.dart';

class AppointmentsState extends ChangeNotifier {
  static final AppointmentsState _instance = AppointmentsState._internal();
  factory AppointmentsState() => _instance;

  AppointmentsState._internal() {
    loadAppointments();
  }

  List<Appointment> _appointments = [];
  bool isLoading = false;
  bool hasError = false;

  List<Appointment> get allAppointments => List.unmodifiable(_appointments);

  Future<void> loadAppointments() async {
    isLoading = true;
    hasError = false;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 2));
      _initSampleData();
      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      hasError = true;
      notifyListeners();
    }
  }

  Future<void> refreshAppointments() async {
    return loadAppointments();
  }

  void updateAppointmentStatus(String id, String newStatus) {
    final index = _appointments.indexWhere((a) => a.id == id);
    if (index != -1) {
      _appointments[index].status = newStatus;
      notifyListeners();
    }
  }

  void _initSampleData() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final nextDay = today.add(const Duration(days: 2));

    _appointments = [
      // Today
      Appointment(
        id: '1',
        patientInitials: 'MA',
        patientName: 'Mona Ali',
        patientId: '000',
        type: 'New Visit',
        queueNumber: '01',
        date: today,
        time: '08:15 AM',
        status: 'Completed',
        paymentStatus: 'Paid',
      ),
      Appointment(
        id: '2',
        patientInitials: 'FA',
        patientName: 'Fatma Ahmed',
        patientId: '01100230991',
        type: 'Follow Up',
        queueNumber: '02',
        date: today,
        time: '09:00 AM',
        status: 'In Consultation',
        paymentStatus: 'Paid',
      ),
      Appointment(
        id: '3',
        patientInitials: 'RA',
        patientName: 'Reem Ahmed',
        patientId: '01100230980',
        type: 'Follow Up',
        queueNumber: '03',
        date: today,
        time: '09:45 AM',
        status: 'Waiting',
        paymentStatus: 'Paid',
      ),
      // Tomorrow
      Appointment(
        id: '4',
        patientInitials: 'AA',
        patientName: 'Ali Ahmed',
        patientId: '01100230981',
        type: 'Follow Up',
        queueNumber: '01',
        date: tomorrow,
        time: '10:00 AM',
        status: 'Waiting',
        paymentStatus: 'Paid',
      ),
      Appointment(
        id: '5',
        patientInitials: 'SK',
        patientName: 'Sara Khaled',
        patientId: '000',
        type: 'Consultation',
        queueNumber: '02',
        date: tomorrow,
        time: '10:30 AM',
        status: 'Waiting',
        paymentStatus: 'Unpaid',
      ),
      // Day after tomorrow
      Appointment(
        id: '6',
        patientInitials: 'OM',
        patientName: 'Omar Mahmoud',
        patientId: '000',
        type: 'New Visit',
        queueNumber: '01',
        date: nextDay,
        time: '11:00 AM',
        status: 'Waiting',
        paymentStatus: 'Paid',
      ),
    ];
  }
}
