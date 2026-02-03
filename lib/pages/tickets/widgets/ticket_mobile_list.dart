import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../models/models.dart';
import '../../../providers/ticket_provider.dart';
import '../../../theme/theme.dart';
import '../../../widgets/ticket_card.dart';
import 'ticket_form_dialog.dart';

class TicketMobileList extends StatelessWidget {
  const TicketMobileList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final ticketProvider = context.watch<TicketProvider>();
    final tickets = ticketProvider.tickets;

    if (tickets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.confirmation_number_outlined,
              size: 80,
              color: theme.secondaryText.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No hay tickets registrados',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: theme.secondaryText,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Presiona el botón + para crear uno',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: theme.secondaryText.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: tickets.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        return TicketCard(
          ticket: ticket,
          onEdit: () => _editTicket(context, ticket),
          onDelete: () => _deleteTicket(context, ticket, theme),
        );
      },
    );
  }

  void _editTicket(BuildContext context, Ticket ticket) {
    showDialog(
      context: context,
      builder: (context) => TicketFormDialog(ticket: ticket),
    );
  }

  void _deleteTicket(BuildContext context, Ticket ticket, AppTheme theme) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.secondaryBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Row(
          children: [
            Icon(Icons.warning_rounded, color: theme.error, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Confirmar Eliminación',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: theme.primaryText,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          '¿Está seguro de eliminar el ticket ${ticket.id}?\n\nEsta acción no se puede deshacer.',
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: theme.secondaryText,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancelar',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: theme.secondaryText,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<TicketProvider>().deleteTicket(ticket.id);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Ticket eliminado exitosamente',
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                  backgroundColor: theme.success,
                  duration: const Duration(seconds: 3),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.error,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Eliminar',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
