// TechSummit 2026 - Attendee Provider
// Manages attendee registration and check-in (in-memory only)

import 'package:flutter/material.dart';
import 'package:control_eventos_demo/models/models.dart';
import 'package:control_eventos_demo/data/mock_data.dart';

class AttendeeProvider extends ChangeNotifier {
  List<Attendee> _attendees = List.from(mockAttendees);

  List<Attendee> get attendees => _attendees;

  int get totalAttendees => _attendees.length;

  int get checkedInCount => _attendees.where((a) => a.checkedIn).length;

  int get pendingCheckInCount => _attendees.where((a) => !a.checkedIn).length;

  double get checkInRate =>
      totalAttendees > 0 ? (checkedInCount / totalAttendees) * 100 : 0.0;

  List<Attendee> getAttendeesByTicketType(String ticketType) {
    return _attendees.where((a) => a.ticketType == ticketType).toList();
  }

  List<Attendee> getCheckedInAttendees() {
    return _attendees.where((a) => a.checkedIn).toList();
  }

  List<Attendee> getPendingCheckIn() {
    return _attendees.where((a) => !a.checkedIn).toList();
  }

  Attendee? getAttendeeById(String id) {
    try {
      return _attendees.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  Attendee? getAttendeeByEmail(String email) {
    try {
      return _attendees.firstWhere((a) => a.email == email);
    } catch (e) {
      return null;
    }
  }

  void addAttendee(Attendee attendee) {
    _attendees.add(attendee);
    notifyListeners();
  }

  void updateAttendee(Attendee updatedAttendee) {
    final index = _attendees.indexWhere((a) => a.id == updatedAttendee.id);
    if (index != -1) {
      _attendees[index] = updatedAttendee;
      notifyListeners();
    }
  }

  void deleteAttendee(String id) {
    _attendees.removeWhere((a) => a.id == id);
    notifyListeners();
  }

  void toggleCheckIn(String id) {
    final index = _attendees.indexWhere((a) => a.id == id);
    if (index != -1) {
      final attendee = _attendees[index];
      _attendees[index] = attendee.copyWith(
        checkedIn: !attendee.checkedIn,
        checkInTime: !attendee.checkedIn ? DateTime.now() : null,
      );
      notifyListeners();
    }
  }

  List<Attendee> searchAttendees(String query) {
    if (query.isEmpty) return _attendees;

    final lowerQuery = query.toLowerCase();
    return _attendees.where((attendee) {
      return attendee.name.toLowerCase().contains(lowerQuery) ||
          attendee.email.toLowerCase().contains(lowerQuery) ||
          attendee.id.toLowerCase().contains(lowerQuery) ||
          (attendee.company?.toLowerCase().contains(lowerQuery) ?? false) ||
          (attendee.jobTitle?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }
}
