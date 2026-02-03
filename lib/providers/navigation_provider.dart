// TechSummit 2026 - Navigation Provider
// Manages page navigation state across the application

import 'package:flutter/material.dart';

class NavigationProvider extends ChangeNotifier {
  String _currentRoute = '/';

  String get currentRoute => _currentRoute;

  void setCurrentRoute(String route) {
    if (_currentRoute != route) {
      _currentRoute = route;
      notifyListeners();
    }
  }

  // Page titles for header
  String getPageTitle(String route) {
    switch (route) {
      case '/':
        return 'Dashboard';
      case '/tickets':
        return 'Gestión de Tickets';
      case '/attendees':
        return 'Registro de Asistentes';
      case '/agenda':
        return 'Agenda del Evento';
      case '/reports':
        return 'Reportes y Estadísticas';
      case '/settings':
        return 'Configuración';
      default:
        return 'TechSummit 2026';
    }
  }
}
