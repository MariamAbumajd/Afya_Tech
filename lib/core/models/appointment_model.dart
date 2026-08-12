

class Appointment {
  final String id;
  final String patientInitials;
  final String patientName;
  final String patientId;
  final String type;
  final String queueNumber;
  final DateTime date;
  final String time;
  String status;
  final String paymentStatus;

  Appointment({
    required this.id,
    required this.patientInitials,
    required this.patientName,
    required this.patientId,
    required this.type,
    required this.queueNumber,
    required this.date,
    required this.time,
    required this.status,
    required this.paymentStatus,
  });
}
