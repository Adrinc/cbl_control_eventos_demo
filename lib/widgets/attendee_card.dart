import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../functions/date_format_event.dart';
import '../models/models.dart';
import '../theme/theme.dart';

class AttendeeCard extends StatelessWidget {
  final Attendee attendee;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onToggleCheckIn;

  const AttendeeCard({
    Key? key,
    required this.attendee,
    this.onEdit,
    this.onDelete,
    this.onToggleCheckIn,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Avatar + Name + Check-in Badge
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        theme.primaryColor,
                        theme.secondaryColor,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: Text(
                      attendee.name.substring(0, 1).toUpperCase(),
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        attendee.name,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: theme.primaryText,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (attendee.company != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          attendee.company!,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: theme.secondaryText,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: attendee.checkedIn
                        ? theme.success.withOpacity(0.1)
                        : theme.warning.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: attendee.checkedIn
                          ? theme.success.withOpacity(0.3)
                          : theme.warning.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        attendee.checkedIn
                            ? Icons.check_circle_rounded
                            : Icons.pending_rounded,
                        color:
                            attendee.checkedIn ? theme.success : theme.warning,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        attendee.checkedIn ? 'Check-in' : 'Pendiente',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: attendee.checkedIn
                              ? theme.success
                              : theme.warning,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Email
            _buildInfoRow(
              theme,
              Icons.email_rounded,
              'Email',
              attendee.email,
            ),
            const SizedBox(height: 10),

            // Ticket type
            Row(
              children: [
                Icon(
                  Icons.confirmation_number_rounded,
                  color: theme.secondaryText,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  'Ticket:',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: theme.secondaryText,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    attendee.ticketType,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Registration date
            _buildInfoRow(
              theme,
              Icons.event_rounded,
              'Registrado',
              formatDateTimeFull(attendee.registrationDate),
            ),

            if (attendee.checkedIn && attendee.checkInTime != null) ...[
              const SizedBox(height: 10),
              _buildInfoRow(
                theme,
                Icons.access_time_rounded,
                'Check-in',
                formatDateTimeFull(attendee.checkInTime!),
              ),
            ],

            // Action buttons
            if (onToggleCheckIn != null ||
                onEdit != null ||
                onDelete != null) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  if (onToggleCheckIn != null)
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: onToggleCheckIn,
                        icon: Icon(
                          attendee.checkedIn
                              ? Icons.cancel_rounded
                              : Icons.check_circle_rounded,
                          size: 18,
                        ),
                        label: Text(
                          attendee.checkedIn ? 'Cancelar' : 'Check-in',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: attendee.checkedIn
                              ? theme.warning
                              : theme.success,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  if (onToggleCheckIn != null &&
                      (onEdit != null || onDelete != null))
                    const SizedBox(width: 8),
                  if (onEdit != null)
                    IconButton(
                      onPressed: onEdit,
                      icon: const Icon(Icons.edit_rounded),
                      color: theme.primaryColor,
                      style: IconButton.styleFrom(
                        backgroundColor: theme.primaryColor.withOpacity(0.1),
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
