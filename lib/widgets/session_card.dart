import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../functions/date_format_event.dart';
import '../models/models.dart';
import '../theme/theme.dart';

class SessionCard extends StatelessWidget {
  final Session session;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onViewDetails;

  const SessionCard({
    Key? key,
    required this.session,
    this.onEdit,
    this.onDelete,
    this.onViewDetails,
  }) : super(key: key);

  Color _getTypeColor(AppTheme theme) {
    switch (session.type) {
      case SessionType.keynote:
        return theme.primaryColor;
      case SessionType.workshop:
        return theme.secondaryColor;
      case SessionType.panel:
        return theme.tertiaryColor;
      case SessionType.networking:
        return theme.alternate;
    }
  }

  String _getTypeText() {
    switch (session.type) {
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

  IconData _getTypeIcon() {
    switch (session.type) {
      case SessionType.keynote:
        return Icons.campaign_rounded;
      case SessionType.workshop:
        return Icons.engineering_rounded;
      case SessionType.panel:
        return Icons.groups_rounded;
      case SessionType.networking:
        return Icons.handshake_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final typeColor = _getTypeColor(theme);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.secondaryBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.tertiaryBackground,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.primaryText.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header con tipo de sesión
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  typeColor.withOpacity(0.1),
                  typeColor.withOpacity(0.05),
                ],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  _getTypeIcon(),
                  color: typeColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  _getTypeText(),
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: typeColor,
                  ),
                ),
                const Spacer(),
                if (session.isFull)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: theme.error.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'LLENO',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: theme.error,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Contenido
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título
                Text(
                  session.title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),

                // Speaker
                _buildInfoRow(
                  theme,
                  Icons.person_rounded,
                  'Ponente',
                  session.speaker,
                ),
                const SizedBox(height: 10),

                // Room
                _buildInfoRow(
                  theme,
                  Icons.meeting_room_rounded,
                  'Sala',
                  session.room,
                ),
                const SizedBox(height: 10),

                // Time
                _buildInfoRow(
                  theme,
                  Icons.schedule_rounded,
                  'Hora',
                  formatDateTimeFull(session.startTime),
                ),
                const SizedBox(height: 10),

                // Capacity
                Row(
                  children: [
                    Icon(
                      Icons.people_rounded,
                      color: theme.secondaryText,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Capacidad:',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: theme.secondaryText,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${session.enrolled}/${session.capacity}',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: theme.primaryText,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: session.occupancyRate / 100,
                        backgroundColor: theme.tertiaryBackground,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          session.occupancyRate >= 90
                              ? theme.error
                              : session.occupancyRate >= 70
                                  ? theme.warning
                                  : theme.success,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${session.occupancyRate.toStringAsFixed(0)}%',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: theme.secondaryText,
                      ),
                    ),
                  ],
                ),

                // Action buttons
                if (onViewDetails != null ||
                    onEdit != null ||
                    onDelete != null) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (onViewDetails != null)
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: onViewDetails,
                            icon: const Icon(Icons.info_rounded, size: 18),
                            label: Text(
                              'Detalles',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.primaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      if (onViewDetails != null &&
                          (onEdit != null || onDelete != null))
                        const SizedBox(width: 8),
                      if (onEdit != null)
                        IconButton(
                          onPressed: onEdit,
                          icon: const Icon(Icons.edit_rounded),
                          color: theme.primaryColor,
                          style: IconButton.styleFrom(
                            backgroundColor:
                                theme.primaryColor.withOpacity(0.1),
                          ),
                        ),
                      if (onDelete != null) ...[
                        const SizedBox(width: 4),
                        IconButton(
                          onPressed: onDelete,
                          icon: const Icon(Icons.delete_rounded),
                          color: theme.error,
                          style: IconButton.styleFrom(
                            backgroundColor: theme.error.withOpacity(0.1),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    AppTheme theme,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          color: theme.secondaryText,
          size: 18,
        ),
        const SizedBox(width: 8),
        Text(
          '$label:',
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: theme.secondaryText,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: theme.primaryText,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
