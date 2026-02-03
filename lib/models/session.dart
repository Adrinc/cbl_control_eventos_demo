// TechSummit 2026 - Session Model

class Session {
  final String id;
  final String title;
  final String speaker;
  final String? speakerTitle;
  final String? speakerCompany;
  final SessionType type;
  final String room;
  final DateTime startTime;
  final DateTime endTime;
  final int capacity;
  final int enrolled;
  final String? description;
  final List<String> tags;

  Session({
    required this.id,
    required this.title,
    required this.speaker,
    this.speakerTitle,
    this.speakerCompany,
    required this.type,
    required this.room,
    required this.startTime,
    required this.endTime,
    required this.capacity,
    required this.enrolled,
    this.description,
    this.tags = const [],
  });

  bool get isFull => enrolled >= capacity;

  double get occupancyRate => (enrolled / capacity) * 100;

  int get availableSeats => capacity - enrolled;

  Duration get duration => endTime.difference(startTime);

  Session copyWith({
    String? id,
    String? title,
    String? speaker,
    String? speakerTitle,
    String? speakerCompany,
    SessionType? type,
    String? room,
    DateTime? startTime,
    DateTime? endTime,
    int? capacity,
    int? enrolled,
    String? description,
    List<String>? tags,
  }) {
    return Session(
      id: id ?? this.id,
      title: title ?? this.title,
      speaker: speaker ?? this.speaker,
      speakerTitle: speakerTitle ?? this.speakerTitle,
      speakerCompany: speakerCompany ?? this.speakerCompany,
      type: type ?? this.type,
      room: room ?? this.room,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      capacity: capacity ?? this.capacity,
      enrolled: enrolled ?? this.enrolled,
      description: description ?? this.description,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'speaker': speaker,
      'speakerTitle': speakerTitle,
      'speakerCompany': speakerCompany,
      'type': type.toString(),
      'room': room,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'capacity': capacity,
      'enrolled': enrolled,
      'description': description,
      'tags': tags,
    };
  }
}

enum SessionType {
  keynote,
  workshop,
  panel,
  networking;

  String get displayName {
    switch (this) {
      case SessionType.keynote:
        return 'Keynote';
      case SessionType.workshop:
        return 'Workshop';
      case SessionType.panel:
        return 'Panel';
      case SessionType.networking:
        return 'Networking';
    }
  }
}
