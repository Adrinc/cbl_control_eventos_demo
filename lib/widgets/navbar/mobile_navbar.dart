import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../helpers/constants.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/theme_provider.dart';
import '../../theme/theme.dart';

class MobileNavbar extends StatelessWidget {
  const MobileNavbar({Key? key}) : super(key: key);

  Future<void> _launchCBLunaUrl() async {
    final uri = Uri.parse(cblunaUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final navigationProvider = context.watch<NavigationProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    return Drawer(
      backgroundColor: theme.secondaryBackground,
      child: Column(
        children: [
          // Header with logo
          Container(
            height: 160,
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.primaryColor,
                  theme.secondaryColor,
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.event_rounded,
                      color: theme.primaryColor,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    eventName,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  Text(
                    'Control de Eventos',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withOpacity(0.9),
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Navigation items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                _NavItem(
                  icon: Icons.dashboard_rounded,
                  label: 'Dashboard',
                  route: dashboardRoute,
                  isActive: navigationProvider.currentRoute == dashboardRoute,
                  onTap: () {
                    navigationProvider.setCurrentRoute(dashboardRoute);
                    Navigator.of(context).pop();
                  },
                ),
                _NavItem(
                  icon: Icons.confirmation_number_rounded,
                  label: 'Tickets',
                  route: ticketsRoute,
                  isActive: navigationProvider.currentRoute == ticketsRoute,
                  onTap: () {
                    navigationProvider.setCurrentRoute(ticketsRoute);
                    Navigator.of(context).pop();
                  },
                ),
                _NavItem(
                  icon: Icons.people_rounded,
                  label: 'Asistentes',
                  route: attendeesRoute,
                  isActive: navigationProvider.currentRoute == attendeesRoute,
                  onTap: () {
                    navigationProvider.setCurrentRoute(attendeesRoute);
                    Navigator.of(context).pop();
                  },
                ),
                _NavItem(
                  icon: Icons.calendar_month_rounded,
                  label: 'Agenda',
                  route: agendaRoute,
                  isActive: navigationProvider.currentRoute == agendaRoute,
                  onTap: () {
                    navigationProvider.setCurrentRoute(agendaRoute);
                    Navigator.of(context).pop();
                  },
                ),
                _NavItem(
                  icon: Icons.analytics_rounded,
                  label: 'Reportes',
                  route: reportsRoute,
                  isActive: navigationProvider.currentRoute == reportsRoute,
                  onTap: () {
                    navigationProvider.setCurrentRoute(reportsRoute);
                    Navigator.of(context).pop();
                  },
                ),
                _NavItem(
                  icon: Icons.settings_rounded,
                  label: 'Configuración',
                  route: settingsRoute,
                  isActive: navigationProvider.currentRoute == settingsRoute,
                  onTap: () {
                    navigationProvider.setCurrentRoute(settingsRoute);
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),

          // Footer actions
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: theme.tertiaryBackground,
                  width: 1,
                ),
              ),
            ),
            child: Column(
              children: [
                // Theme toggle
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => themeProvider.toggleTheme(),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: theme.tertiaryBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            themeProvider.isDarkMode
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,
                            color: theme.secondaryText,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            themeProvider.isDarkMode
                                ? 'Modo Claro'
                                : 'Modo Oscuro',
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: theme.primaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Exit button
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _launchCBLunaUrl,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: theme.alternate.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: theme.alternate.withOpacity(0.3),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.exit_to_app_rounded,
                            color: theme.alternate,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Salir a CBLuna',
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: theme.alternate,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.route,
    required this.isActive,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: isActive
                  ? theme.primaryColor.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isActive
                    ? theme.primaryColor.withOpacity(0.3)
                    : Colors.transparent,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isActive ? theme.primaryColor : theme.secondaryText,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: isActive ? theme.primaryColor : theme.primaryText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
