import 'package:flutter/foundation.dart';
import '../models/patient_model.dart';

class PatientsState extends ChangeNotifier {
  static final PatientsState _instance = PatientsState._internal();
  factory PatientsState() => _instance;

  PatientsState._internal() {
    loadPatients();
  }

  List<Patient> _patients = [];
  bool isLoading = false;
  bool hasError = false;

  List<Patient> get allPatients => List.unmodifiable(_patients);

  Future<void> loadPatients() async {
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

  Future<void> refreshPatients() async {
    return loadPatients();
  }

  Patient? getPatientById(String id) {
    try {
      return _patients.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  void _initSampleData() {
    _patients = [
      Patient(
        id: '01100230990', // phone is used as id in mock
        initials: 'NA',
        name: 'Nour Ahmed',
        age: 42,
        gender: 'Female',
        phone: '01100230990',
        lastVisitLabel: 'Today',
        visitCount: 12,
        allergy: 'A+', // Just mocking what UI shows
        bloodType: 'A+',
      ),
      Patient(
        id: '01100230991',
        initials: 'FA',
        name: 'Fatma Ahmed',
        age: 25,
        gender: 'Female',
        phone: '01100230991',
        lastVisitLabel: '3 Days Ago',
        visitCount: 9,
        allergy: 'None',
        bloodType: 'O-',
      ),
      Patient(
        id: '01100230980',
        initials: 'RA',
        name: 'Reem Ahmed',
        age: 19,
        gender: 'Female',
        phone: '01100230980',
        lastVisitLabel: '6 Days Ago',
        visitCount: 7,
        allergy: 'Dust',
        bloodType: 'B+',
      ),
      Patient(
        id: '01100230981',
        initials: 'AA',
        name: 'Ali Ahmed',
        age: 32,
        gender: 'Male',
        phone: '01100230981',
        lastVisitLabel: '1 Week Ago',
        visitCount: 8,
        allergy: 'None',
        bloodType: 'AB+',
      ),
    ];
  }
}
