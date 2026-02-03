// TechSummit 2026 - Ticket Provider
// Manages ticket CRUD operations (in-memory only)

import 'package:flutter/material.dart';
import 'package:control_eventos_demo/models/models.dart';
import 'package:control_eventos_demo/data/mock_data.dart';

class TicketProvider extends ChangeNotifier {
  List<Ticket> _tickets = List.from(mockTickets);

  List<Ticket> get tickets => _tickets;

  int get totalTickets => _tickets.length;

  int get paidTickets =>
      _tickets.where((t) => t.status == TicketStatus.paid).length;

  int get pendingTickets =>
      _tickets.where((t) => t.status == TicketStatus.pending).length;

  double get totalRevenue => _tickets
      .where((t) => t.status == TicketStatus.paid)
      .fold(0.0, (sum, ticket) => sum + ticket.price);

  List<Ticket> getTicketsByType(TicketType type) {
    return _tickets.where((t) => t.type == type).toList();
  }

  List<Ticket> getTicketsByStatus(TicketStatus status) {
    return _tickets.where((t) => t.status == status).toList();
  }

  Ticket? getTicketById(String id) {
    try {
      return _tickets.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  void addTicket(Ticket ticket) {
    _tickets.add(ticket);
    notifyListeners();
  }

  void updateTicket(Ticket updatedTicket) {
    final index = _tickets.indexWhere((t) => t.id == updatedTicket.id);
    if (index != -1) {
      _tickets[index] = updatedTicket;
      notifyListeners();
    }
  }

  void deleteTicket(String id) {
    _tickets.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  List<Ticket> searchTickets(String query) {
    if (query.isEmpty) return _tickets;

    final lowerQuery = query.toLowerCase();
    return _tickets.where((ticket) {
      return ticket.attendeeName.toLowerCase().contains(lowerQuery) ||
          ticket.attendeeEmail.toLowerCase().contains(lowerQuery) ||
          ticket.id.toLowerCase().contains(lowerQuery) ||
          (ticket.company?.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }
}
