// TechSummit 2026 - Ticket Model

class Ticket {
  final String id;
  final String attendeeName;
  final String attendeeEmail;
  final TicketType type;
  final double price;
  final TicketStatus status;
  final DateTime purchaseDate;
  final String? company;

  Ticket({
    required this.id,
    required this.attendeeName,
    required this.attendeeEmail,
    required this.type,
    required this.price,
    required this.status,
    required this.purchaseDate,
    this.company,
  });

  Ticket copyWith({
    String? id,
    String? attendeeName,
    String? attendeeEmail,
    TicketType? type,
    double? price,
    TicketStatus? status,
    DateTime? purchaseDate,
    String? company,
  }) {
    return Ticket(
      id: id ?? this.id,
      attendeeName: attendeeName ?? this.attendeeName,
      attendeeEmail: attendeeEmail ?? this.attendeeEmail,
      type: type ?? this.type,
      price: price ?? this.price,
      status: status ?? this.status,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      company: company ?? this.company,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'attendeeName': attendeeName,
      'attendeeEmail': attendeeEmail,
      'type': type.toString(),
      'price': price,
      'status': status.toString(),
      'purchaseDate': purchaseDate.toIso8601String(),
      'company': company,
    };
  }
}

enum TicketType {
  general,
  vip,
  student;

  String get displayName {
    switch (this) {
      case TicketType.general:
        return 'General';
      case TicketType.vip:
        return 'VIP';
      case TicketType.student:
        return 'Estudiante';
    }
  }

  double get price {
    switch (this) {
      case TicketType.general:
        return 2500.0;
      case TicketType.vip:
        return 5500.0;
      case TicketType.student:
        return 1200.0;
    }
  }
}

enum TicketStatus {
  paid,
  pending,
  cancelled;

  String get displayName {
    switch (this) {
      case TicketStatus.paid:
        return 'Pagado';
      case TicketStatus.pending:
        return 'Pendiente';
      case TicketStatus.cancelled:
        return 'Cancelado';
    }
  }
}
