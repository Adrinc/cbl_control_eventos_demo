import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../helpers/constants.dart';
import '../../providers/theme_provider.dart';
import '../../theme/theme.dart';
import 'sidebar_item.dart';

class Sidebar extends StatefulWidget {
  const Sidebar({Key? key}) : super(key: key);

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  bool _isCollapsed = false;

  void _toggleCollapse() {
    setState(() {
      _isCollapsed = !_isCollapsed;
    });
  }

  Future<void> _launchCBLunaUrl() async {
    final uri = Uri.parse(cblunaUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_self', // Abrir en la misma ventana
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final themeProvider = context.watch<ThemeProvider>();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: _isCollapsed ? 80 : 280,
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        border: Border(
          right: BorderSide(
            color: theme.tertiaryBackground,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.primaryText.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header con logo y evento
          Container(
            height: 80,
            padding: EdgeInsets.symmetric(
              horizontal: _isCollapsed ? 14 : 16,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: theme.primaryColor.withOpacity(0.05),
              border: Border(
                bottom: BorderSide(
                  color: theme.tertiaryBackground,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: _isCollapsed
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: theme.primaryColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/favicon.png',
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (!_isCollapsed) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          eventName,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: theme.primaryText,
                            height: 1.2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Text(
                              'Control de Eventos',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: theme.secondaryText,
                                height: 1,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: theme.warning.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                  color: theme.warning.withOpacity(0.4),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'DEMO',
                                style: GoogleFonts.poppins(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: theme.warning,
                                  height: 1,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Navigation items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                SidebarItem(
                  icon: Icons.dashboard_rounded,
                  label: 'Dashboard',
                  route: dashboardRoute,
                  isCollapsed: _isCollapsed,
                ),
                SidebarItem(
                  icon: Icons.confirmation_number_rounded,
                  label: 'Tickets',
                  route: ticketsRoute,
                  isCollapsed: _isCollapsed,
                ),
                SidebarItem(
                  icon: Icons.people_rounded,
                  label: 'Asistentes',
                  route: attendeesRoute,
                  isCollapsed: _isCollapsed,
                ),
                SidebarItem(
                  icon: Icons.calendar_month_rounded,
                  label: 'Agenda',
                  route: agendaRoute,
                  isCollapsed: _isCollapsed,
                ),
                SidebarItem(
                  icon: Icons.analytics_rounded,
                  label: 'Reportes',
                  route: reportsRoute,
                  isCollapsed: _isCollapsed,
                ),
              ],
            ),
          ),

          // Footer section
          Container(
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
                // Exit button to CBLuna
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _launchCBLunaUrl,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: _isCollapsed ? 8 : 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: theme.alternate.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: theme.alternate.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: _isCollapsed
                              ? MainAxisAlignment.center
                              : MainAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.exit_to_app_rounded,
                              color: theme.alternate,
                              size: 22,
                            ),
                            if (!_isCollapsed) ...[
                              const SizedBox(width: 12),
                              Text(
                                'Salir de la demo',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: theme.alternate,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Collapse toggle
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _toggleCollapse,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.tertiaryBackground,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          _isCollapsed
                              ? Icons.keyboard_arrow_right_rounded
                              : Icons.keyboard_arrow_left_rounded,
                          color: theme.secondaryText,
                          size: 24,
                        ),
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
