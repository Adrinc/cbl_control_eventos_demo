import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../helpers/constants.dart';
import '../../providers/attendee_provider.dart';
import '../../theme/theme.dart';
import 'widgets/attendee_form_dialog.dart';
import 'widgets/attendee_mobile_list.dart';
import 'widgets/attendee_pluto_grid.dart';

class AttendeesPage extends StatelessWidget {
  const AttendeesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= mobileSize;
    final attendeeProvider = context.watch<AttendeeProvider>();

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      body: Column(
        children: [
          // Page Header with Stats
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
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.secondaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.people_rounded,
                    color: theme.secondaryColor,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Gestión de Asistentes',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: theme.primaryText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            '${attendeeProvider.attendees.length} registrados',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: theme.secondaryText,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: theme.success.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 14,
                                  color: theme.success,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${attendeeProvider.checkInRate.toStringAsFixed(1)}% check-in',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: theme.success,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (!isMobile)
                  ElevatedButton.icon(
                    onPressed: () => _showNewAttendeeDialog(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.secondaryColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(
                      Icons.person_add_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                    label: Text(
                      'Nuevo Asistente',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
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
                  ? const AttendeeMobileList()
                  : const AttendeePlutoGrid(),
            ),
          ),
        ],
      ),
      floatingActionButton: isMobile
          ? FloatingActionButton.extended(
              onPressed: () => _showNewAttendeeDialog(context),
              backgroundColor: theme.secondaryColor,
              icon: const Icon(Icons.person_add_rounded, color: Colors.white),
              label: Text(
                'Nuevo Asistente',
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

  void _showNewAttendeeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AttendeeFormDialog(),
    );
  }
}
