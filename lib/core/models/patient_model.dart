class Patient {
  final String id;
  final String? initials;
  final String? name;
  final int? age;
  final String? gender;
  final String? phone;
  final String? lastVisitLabel;
  final int? visitCount;
  final String? allergy;
  final String? bloodType;

  Patient({
    required this.id,
    this.initials,
    this.name,
    this.age,
    this.gender,
    this.phone,
    this.lastVisitLabel,
    this.visitCount,
    this.allergy,
    this.bloodType,
  });
}
