import 'package:flutter/foundation.dart';
import 'working_hours_state.dart' as wh;

class DoctorProfile {
  final String id;
  final String name;
  final String title;
  final int yearsOfExperience;

  DoctorProfile({
    required this.id,
    required this.name,
    required this.title,
    required this.yearsOfExperience,
  });
}

class ClinicInfo {
  final String name;
  final String address;
  final String phone;
  final String consultationFee;

  ClinicInfo({
    required this.name,
    required this.address,
    required this.phone,
    required this.consultationFee,
  });
}

class WorkingHour {
  final String day;
  final String timeRange;

  WorkingHour({required this.day, required this.timeRange});
}

class PaymentMethod {
  final String name;
  final bool isEnabled;

  PaymentMethod({required this.name, required this.isEnabled});
}

class ProfileState extends ChangeNotifier {
  static final ProfileState _instance = ProfileState._internal();
  factory ProfileState() => _instance;

  ProfileState._internal() {
    loadProfile();
    wh.WorkingHoursState().addListener(notifyListeners);
  }

  DoctorProfile? doctorProfile;
  ClinicInfo? clinicInfo;
  
  List<WorkingHour> get workingHours {
    return wh.WorkingHoursState().days
        .where((d) => d.isEnabled && d.sessions.isNotEmpty)
        .map((d) => WorkingHour(
              day: d.name,
              timeRange: d.sessions.map((s) => '${s.startTime} - ${s.endTime}').join(', '),
            ))
        .toList();
  }

  List<PaymentMethod> paymentMethods = [];
  
  bool isLoading = false;
  bool hasError = false;

  Future<void> loadProfile() async {
    isLoading = true;
    hasError = false;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate network

      doctorProfile = DoctorProfile(
        id: 'DOC-001',
        name: 'Dr. Ahmed Ali',
        title: 'Clinic Doctor',
        yearsOfExperience: 8,
      );

      clinicInfo = ClinicInfo(
        name: "Dr. Ahmed's Clinic - Nasr City",
        address: "Naser City, Cairo",
        phone: "01100230990",
        consultationFee: "200 EGP",
      );

      // workingHours is dynamically pulled from WorkingHoursState

      paymentMethods = [
        PaymentMethod(name: 'Cash', isEnabled: true),
        PaymentMethod(name: 'Electronic Payment', isEnabled: false),
      ];

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      hasError = true;
      notifyListeners();
    }
  }

  Future<void> refreshProfile() async {
    return loadProfile();
  }

  void updatePaymentMethod(String name, bool isEnabled) {
    final index = paymentMethods.indexWhere((p) => p.name == name);
    if (index != -1) {
      paymentMethods[index] = PaymentMethod(name: name, isEnabled: isEnabled);
      notifyListeners();
    }
  }

  void updateClinicInfo(String name, String address, String phone, String consultationFee) {
    clinicInfo = ClinicInfo(
      name: name,
      address: address,
      phone: phone,
      consultationFee: consultationFee,
    );
    notifyListeners();
  }
}
