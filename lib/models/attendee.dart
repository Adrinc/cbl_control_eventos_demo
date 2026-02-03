// TechSummit 2026 - Attendee Model

class Attendee {
  final String id;
  final String name;
  final String email;
  final String? company;
  final String? jobTitle;
  final String? phone;
  final String ticketType;
  final bool checkedIn;
  final DateTime registrationDate;
  final DateTime? checkInTime;

  Attendee({
    required this.id,
    required this.name,
    required this.email,
    this.company,
    this.jobTitle,
    this.phone,
    required this.ticketType,
    required this.checkedIn,
    required this.registrationDate,
    this.checkInTime,
  });

  Attendee copyWith({
    String? id,
    String? name,
    String? email,
    String? company,
    String? jobTitle,
    String? phone,
    String? ticketType,
    bool? checkedIn,
    DateTime? registrationDate,
    DateTime? checkInTime,
  }) {
    return Attendee(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      company: company ?? this.company,
      jobTitle: jobTitle ?? this.jobTitle,
      phone: phone ?? this.phone,
      ticketType: ticketType ?? this.ticketType,
      checkedIn: checkedIn ?? this.checkedIn,
      registrationDate: registrationDate ?? this.registrationDate,
      checkInTime: checkInTime ?? this.checkInTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'company': company,
      'jobTitle': jobTitle,
      'phone': phone,
      'ticketType': ticketType,
      'checkedIn': checkedIn,
      'registrationDate': registrationDate.toIso8601String(),
      'checkInTime': checkInTime?.toIso8601String(),
    };
  }
}
