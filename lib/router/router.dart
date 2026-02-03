// TechSummit 2026 - Router Configuration
// GoRouter setup with NO transition animations

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:control_eventos_demo/helpers/constants.dart';
import 'package:control_eventos_demo/helpers/globals.dart';

// Pages
import 'package:control_eventos_demo/pages/page_not_found.dart';
import 'package:control_eventos_demo/pages/main_container/main_container_page.dart';
// Dashboard, Tickets, Attendees, Agenda, Reports, Settings (will be created in next phases)
// import 'package:control_eventos_demo/pages/dashboard/dashboard_page.dart';
// import 'package:control_eventos_demo/pages/tickets/tickets_page.dart';
// import 'package:control_eventos_demo/pages/attendees/attendees_page.dart';
// import 'package:control_eventos_demo/pages/agenda/agenda_page.dart';
// import 'package:control_eventos_demo/pages/reports/reports_page.dart';
// import 'package:control_eventos_demo/pages/settings/settings_page.dart';

final GoRouter router = GoRouter(
  debugLogDiagnostics: true,
  navigatorKey: navigatorKey,
  initialLocation: dashboardRoute,
  errorBuilder: (context, state) => const PageNotFoundPage(),
  routes: <RouteBase>[
    // Dashboard (Landing Page)
    GoRoute(
      path: dashboardRoute,
      name: 'dashboard',
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: MainContainerPage(
          child: _buildTemporaryPage(
            'Dashboard',
            'Vista de KPIs, gráficos de ventas y estadísticas del evento',
          ),
        ),
      ),
    ),

    // Tickets Management
    GoRoute(
      path: ticketsRoute,
      name: 'tickets',
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: MainContainerPage(
          child: _buildTemporaryPage(
            'Gestión de Tickets',
            'PlutoGrid con tickets (General, VIP, Estudiante) y formulario CRUD',
          ),
        ),
      ),
    ),

    // Attendees Registration
    GoRoute(
      path: attendeesRoute,
      name: 'attendees',
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: MainContainerPage(
          child: _buildTemporaryPage(
            'Registro de Asistentes',
            'PlutoGrid con asistentes, check-in toggle y búsqueda',
          ),
        ),
      ),
    ),

    // Event Agenda/Sessions
    GoRoute(
      path: agendaRoute,
      name: 'agenda',
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: MainContainerPage(
          child: _buildTemporaryPage(
            'Agenda del Evento',
            'PlutoGrid con sesiones (Keynotes, Workshops, Panels) y horarios',
          ),
        ),
      ),
    ),

    // Reports & Statistics
    GoRoute(
      path: reportsRoute,
      name: 'reports',
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: MainContainerPage(
          child: _buildTemporaryPage(
            'Reportes y Estadísticas',
            'Gráficos Syncfusion avanzados con filtros y análisis',
          ),
        ),
      ),
    ),

    // Settings (Optional)
    GoRoute(
      path: settingsRoute,
      name: 'settings',
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: MainContainerPage(
          child: _buildTemporaryPage(
            'Configuración',
            'Información general del evento y configuraciones',
          ),
        ),
      ),
    ),
  ],
);

// Temporary placeholder widget (will be replaced with actual pages)
Widget _buildTemporaryPage(String title, String description) {
  return Center(
    child: Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.construction,
            size: 80,
            color: Color(0xFF7C3AED),
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3A8A),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            description,
            style: const TextStyle(
              fontSize: 18,
              color: Color(0xFF6B7280),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          const Text(
            'TechSummit 2026 - En construcción',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    ),
  );
}
