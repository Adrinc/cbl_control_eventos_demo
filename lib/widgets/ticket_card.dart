import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../functions/date_format_event.dart';
import '../models/models.dart';
import '../theme/theme.dart';

class TicketCard extends StatelessWidget {
  final Ticket ticket;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const TicketCard({
    Key? key,
    required this.ticket,
    this.onEdit,
    this.onDelete,
  }) : super(key: key);

  Color _getStatusColor(AppTheme theme) {
    switch (ticket.status) {
      case TicketStatus.paid:
        return theme.success;
      case TicketStatus.pending:
        return theme.warning;
      case TicketStatus.cancelled:
        return theme.error;
    }
  }

  String _getStatusText() {
    switch (ticket.status) {
      case TicketStatus.paid:
        return 'Pagado';
      case TicketStatus.pending:
        return 'Pendiente';
      case TicketStatus.cancelled:
        return 'Cancelado';
    }
  }

  String _getTypeText() {
    switch (ticket.type) {
      case TicketType.general:
        return 'General';
      case TicketType.vip:
        return 'VIP';
      case TicketType.student:
        return 'Estudiante';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final statusColor = _getStatusColor(theme);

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
            // Header: Ticket ID + Status Badge
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.confirmation_number_rounded,
                    color: theme.primaryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Ticket #${ticket.id}',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryText,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: statusColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    _getStatusText(),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Attendee name
            _buildInfoRow(
              theme,
              Icons.person_rounded,
              'Asistente',
              ticket.attendeeName,
            ),
            const SizedBox(height: 10),

            // Ticket type
            _buildInfoRow(
              theme,
              Icons.category_rounded,
              'Tipo',
              _getTypeText(),
            ),
            const SizedBox(height: 10),

            // Price
            _buildInfoRow(
              theme,
              Icons.payments_rounded,
              'Precio',
              '\$${ticket.price.toStringAsFixed(2)}',
            ),
            const SizedBox(height: 10),

            // Purchase date
            _buildInfoRow(
              theme,
              Icons.event_rounded,
              'Comprado',
              formatDateTimeFull(ticket.purchaseDate),
            ),

            // Action buttons
            if (onEdit != null || onDelete != null) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  if (onEdit != null)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onEdit,
                        icon: const Icon(Icons.edit_rounded, size: 18),
                        label: Text(
                          'Editar',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: theme.primaryColor,
                          side: BorderSide(color: theme.primaryColor),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  if (onEdit != null && onDelete != null)
                    const SizedBox(width: 8),
                  if (onDelete != null)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onDelete,
                        icon: const Icon(Icons.delete_rounded, size: 18),
                        label: Text(
                          'Eliminar',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: theme.error,
                          side: BorderSide(color: theme.error),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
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
