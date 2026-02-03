import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../helpers/constants.dart';
import '../../models/models.dart';
import '../../providers/session_provider.dart';
import '../../theme/theme.dart';
import 'widgets/session_form_dialog.dart';
import 'widgets/session_mobile_list.dart';
import 'widgets/session_pluto_grid.dart';

class AgendaPage extends StatefulWidget {
  const AgendaPage({Key? key}) : super(key: key);

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  SessionType? _selectedFilter;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= mobileSize;
    final sessionProvider = context.watch<SessionProvider>();

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      body: Column(
        children: [
          // Page Header with Filter Tabs
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.secondaryBackground,
              border: Border(
                bottom: BorderSide(
                  color: theme.tertiaryBackground,
                  width: 1,
                ),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.tertiaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.event_note_rounded,
                        color: theme.tertiaryColor,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Agenda del Evento',
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: theme.primaryText,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${sessionProvider.sessions.length} sesiones programadas',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: theme.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!isMobile)
                      ElevatedButton.icon(
                        onPressed: () => _showNewSessionDialog(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.tertiaryColor,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(
                          Icons.add_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                        label: Text(
                          'Nueva Sesión',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),

                // Filter Tabs
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(
                        theme,
                        'Todas',
                        null,
                        Icons.grid_view_rounded,
                        sessionProvider.sessions.length,
                      ),
                      const SizedBox(width: 12),
                      _buildFilterChip(
                        theme,
                        'Keynotes',
                        SessionType.keynote,
                        Icons.campaign_rounded,
                        sessionProvider
                            .getSessionsByType(SessionType.keynote)
                            .length,
                      ),
                      const SizedBox(width: 12),
                      _buildFilterChip(
                        theme,
                        'Workshops',
                        SessionType.workshop,
                        Icons.engineering_rounded,
                        sessionProvider
                            .getSessionsByType(SessionType.workshop)
                            .length,
                      ),
                      const SizedBox(width: 12),
                      _buildFilterChip(
                        theme,
                        'Panels',
                        SessionType.panel,
                        Icons.groups_rounded,
                        sessionProvider
                            .getSessionsByType(SessionType.panel)
                            .length,
                      ),
                      const SizedBox(width: 12),
                      _buildFilterChip(
                        theme,
                        'Networking',
                        SessionType.networking,
                        Icons.handshake_rounded,
                        sessionProvider
                            .getSessionsByType(SessionType.networking)
                            .length,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Content Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: isMobile
                  ? SessionMobileList(filterType: _selectedFilter)
                  : SessionPlutoGrid(filterType: _selectedFilter),
            ),
          ),
        ],
      ),
      floatingActionButton: isMobile
          ? FloatingActionButton.extended(
              onPressed: () => _showNewSessionDialog(context),
              backgroundColor: theme.tertiaryColor,
              icon: const Icon(Icons.add_rounded, color: Colors.white),
              label: Text(
                'Nueva Sesión',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildFilterChip(
    AppTheme theme,
    String label,
    SessionType? type,
    IconData icon,
    int count,
  ) {
    final isSelected = _selectedFilter == type;

    Color chipColor;
    if (type == null) {
      chipColor = theme.tertiaryColor;
    } else {
      switch (type) {
        case SessionType.keynote:
          chipColor = theme.primaryColor;
          break;
        case SessionType.workshop:
          chipColor = theme.secondaryColor;
          break;
        case SessionType.panel:
          chipColor = theme.tertiaryColor;
          break;
        case SessionType.networking:
          chipColor = theme.alternate;
          break;
      }
    }

    return InkWell(
      onTap: () {
        setState(() {
          _selectedFilter = type;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? chipColor.withOpacity(0.15)
              : theme.primaryBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? chipColor : theme.tertiaryBackground,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? chipColor : theme.secondaryText,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? chipColor : theme.primaryText,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? chipColor.withOpacity(0.2)
                    : theme.tertiaryBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                count.toString(),
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? chipColor : theme.secondaryText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showNewSessionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const SessionFormDialog(),
    );
  }
}
