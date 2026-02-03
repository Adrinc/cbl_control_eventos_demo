import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../models/models.dart';
import '../../../providers/session_provider.dart';
import '../../../theme/theme.dart';
import '../../../widgets/session_card.dart';
import 'session_form_dialog.dart';

class SessionMobileList extends StatelessWidget {
  final SessionType? filterType;

  const SessionMobileList({
    Key? key,
    this.filterType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final sessionProvider = context.watch<SessionProvider>();

    // Filtrar sesiones por tipo si hay filtro activo
    final sessions = filterType == null
        ? sessionProvider.sessions
        : sessionProvider.getSessionsByType(filterType!);

    if (sessions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_busy_rounded,
              size: 80,
              color: theme.secondaryText.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              filterType == null
                  ? 'No hay sesiones programadas'
                  : 'No hay sesiones de este tipo',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: theme.secondaryText,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Presiona el botón + para crear una',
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
      itemCount: sessions.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final session = sessions[index];
        return SessionCard(
          session: session,
          onViewDetails: () {
            // Podría mostrar un bottom sheet con más detalles
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Detalles: ${session.title}',
                  style: GoogleFonts.poppins(fontSize: 14),
                ),
                duration: const Duration(seconds: 2),
              ),
            );
          },
          onEdit: () => _editSession(context, session),
          onDelete: () => _deleteSession(context, session, theme),
        );
      },
    );
  }

  void _editSession(BuildContext context, Session session) {
    showDialog(
      context: context,
      builder: (context) => SessionFormDialog(session: session),
    );
  }

  void _deleteSession(BuildContext context, Session session, AppTheme theme) {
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
          '¿Está seguro de eliminar la sesión "${session.title}"?\n\nEsta acción no se puede deshacer.',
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
              context.read<SessionProvider>().deleteSession(session.id);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Sesión eliminada exitosamente',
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
