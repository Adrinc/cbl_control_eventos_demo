// TechSummit 2026 - Session Provider
// Manages event sessions and agenda (in-memory only)

import 'package:flutter/material.dart';
import 'package:control_eventos_demo/models/models.dart';
import 'package:control_eventos_demo/data/mock_data.dart';

class SessionProvider extends ChangeNotifier {
  List<Session> _sessions = List.from(mockSessions);

  List<Session> get sessions => _sessions;

  int get totalSessions => _sessions.length;

  int get fullSessions => _sessions.where((s) => s.isFull).length;

  double get averageOccupancy => _sessions.isNotEmpty
      ? _sessions.map((s) => s.occupancyRate).reduce((a, b) => a + b) /
          _sessions.length
      : 0.0;

  List<Session> getSessionsByType(SessionType type) {
    return _sessions.where((s) => s.type == type).toList();
  }

  List<Session> getSessionsByRoom(String room) {
    return _sessions.where((s) => s.room == room).toList();
  }

  List<Session> getSessionsByDate(DateTime date) {
    return _sessions.where((s) {
      return s.startTime.year == date.year &&
          s.startTime.month == date.month &&
          s.startTime.day == date.day;
    }).toList();
  }

  List<Session> getUpcomingSessions() {
    final now = DateTime.now();
    return _sessions.where((s) => s.startTime.isAfter(now)).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  List<Session> getSessionsByDay(int day) {
    return _sessions.where((s) => s.startTime.day == day).toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
  }

  Session? getSessionById(String id) {
    try {
      return _sessions.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  void addSession(Session session) {
    _sessions.add(session);
    _sessions.sort((a, b) => a.startTime.compareTo(b.startTime));
    notifyListeners();
  }

  void updateSession(Session updatedSession) {
    final index = _sessions.indexWhere((s) => s.id == updatedSession.id);
    if (index != -1) {
      _sessions[index] = updatedSession;
      _sessions.sort((a, b) => a.startTime.compareTo(b.startTime));
      notifyListeners();
    }
  }

  void deleteSession(String id) {
    _sessions.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  void enrollAttendee(String sessionId) {
    final index = _sessions.indexWhere((s) => s.id == sessionId);
    if (index != -1) {
      final session = _sessions[index];
      if (!session.isFull) {
        _sessions[index] = session.copyWith(enrolled: session.enrolled + 1);
        notifyListeners();
      }
    }
  }

  void unenrollAttendee(String sessionId) {
    final index = _sessions.indexWhere((s) => s.id == sessionId);
    if (index != -1) {
      final session = _sessions[index];
      if (session.enrolled > 0) {
        _sessions[index] = session.copyWith(enrolled: session.enrolled - 1);
        notifyListeners();
      }
    }
  }

  List<Session> searchSessions(String query) {
    if (query.isEmpty) return _sessions;

    final lowerQuery = query.toLowerCase();
    return _sessions.where((session) {
      return session.title.toLowerCase().contains(lowerQuery) ||
          session.speaker.toLowerCase().contains(lowerQuery) ||
          session.room.toLowerCase().contains(lowerQuery) ||
          session.id.toLowerCase().contains(lowerQuery) ||
          (session.description?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }
}
