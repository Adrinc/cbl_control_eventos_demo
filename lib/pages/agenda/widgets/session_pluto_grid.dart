import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';

import '../../../functions/date_format_event.dart';
import '../../../models/models.dart';
import '../../../providers/session_provider.dart';
import '../../../theme/theme.dart';
import 'session_form_dialog.dart';

class SessionPlutoGrid extends StatefulWidget {
  final SessionType? filterType;

  const SessionPlutoGrid({
    Key? key,
    this.filterType,
  }) : super(key: key);

  @override
  State<SessionPlutoGrid> createState() => _SessionPlutoGridState();
}

class _SessionPlutoGridState extends State<SessionPlutoGrid> {
  late PlutoGridStateManager stateManager;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final themeMode = Theme.of(context).brightness;
    final sessionProvider = context.watch<SessionProvider>();

    // Filtrar sesiones por tipo si hay filtro activo
    final sessions = widget.filterType == null
        ? sessionProvider.sessions
        : sessionProvider.getSessionsByType(widget.filterType!);

    final columns = _buildColumns(theme);
    final rows = _buildRows(sessions, theme);

    return Container(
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
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: PlutoGrid(
          key: ValueKey('agenda_grid_$themeMode'),
          columns: columns,
          rows: [],
          onLoaded: (PlutoGridOnLoadedEvent event) {
            stateManager = event.stateManager;
            stateManager.setShowColumnFilter(true);
          },
          createFooter: (stateManager) {
            return PlutoLazyPagination(
              stateManager: stateManager,
              pageSizeToMove: 15,
              initialPage: 1,
              initialFetch: true,
              fetchWithSorting: true,
              fetchWithFiltering: true,
              fetch: (PlutoLazyPaginationRequest request) async {
                final sessionProvider = context.read<SessionProvider>();
                final sessions = sessionProvider.sessions;
                final allRows = _buildRows(sessions, theme);
                final pageSize = 15;
                final startIndex = (request.page - 1) * pageSize;
                final endIndex = startIndex + pageSize > allRows.length
                    ? allRows.length
                    : startIndex + pageSize;
                final pageRows = allRows.sublist(startIndex, endIndex);
                return PlutoLazyPaginationResponse(
                  totalPage: (allRows.length / pageSize).ceil(),
                  rows: pageRows,
                );
              },
            );
          },
          configuration: PlutoGridConfiguration(
            style: PlutoGridStyleConfig(
              gridBackgroundColor: theme.secondaryBackground,
              activatedColor: theme.tertiaryColor.withOpacity(0.1),
              checkedColor: theme.tertiaryColor.withOpacity(0.3),
              cellTextStyle: GoogleFonts.poppins(
                fontSize: 13,
                color: theme.primaryText,
              ),
              columnTextStyle: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
              menuBackgroundColor: theme.secondaryBackground,
              gridBorderColor: theme.tertiaryBackground,
              borderColor: theme.tertiaryBackground,
              activatedBorderColor: theme.tertiaryColor,
              inactivatedBorderColor: theme.tertiaryBackground,
              rowColor: theme.secondaryBackground,
              oddRowColor: theme.primaryBackground,
              evenRowColor: theme.secondaryBackground,
              columnHeight: 48,
              rowHeight: 56,
            ),
            columnSize: const PlutoGridColumnSizeConfig(
              autoSizeMode: PlutoAutoSizeMode.scale,
              resizeMode: PlutoResizeMode.normal,
            ),
          ),
        ),
      ),
    );
  }

  List<PlutoColumn> _buildColumns(AppTheme theme) {
    return [
      PlutoColumn(
        title: 'Sesión',
        field: 'title',
        type: PlutoColumnType.text(),
        width: 250,
        enableColumnDrag: false,
        enableRowDrag: false,
        enableRowChecked: false,
        renderer: (rendererContext) {
          final data = rendererContext.cell.value as Map<String, dynamic>;
          final type = data['type'] as SessionType;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Icon(
                  _getTypeIcon(type),
                  size: 18,
                  color: _getTypeColor(theme, type),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    data['title'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Speaker',
        field: 'speaker',
        type: PlutoColumnType.text(),
        width: 180,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Icon(
                  Icons.person_rounded,
                  size: 16,
                  color: theme.secondaryText,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    rendererContext.cell.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: theme.primaryText,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Tipo',
        field: 'type',
        type: PlutoColumnType.text(),
        width: 130,
        renderer: (rendererContext) {
          final data = rendererContext.cell.value as Map<String, dynamic>;
          final type = data['type'] as SessionType;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getTypeColor(theme, type).withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: _getTypeColor(theme, type).withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                data['name'] as String,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _getTypeColor(theme, type),
                ),
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Sala',
        field: 'room',
        type: PlutoColumnType.text(),
        width: 150,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Icon(
                  Icons.meeting_room_rounded,
                  size: 14,
                  color: theme.secondaryText,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    rendererContext.cell.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: theme.secondaryText,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Hora',
        field: 'startTime',
        type: PlutoColumnType.text(),
        width: 180,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 14,
                  color: theme.secondaryText,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    rendererContext.cell.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: theme.secondaryText,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Capacidad',
        field: 'capacity',
        type: PlutoColumnType.text(),
        width: 150,
        renderer: (rendererContext) {
          final data = rendererContext.cell.value as Map<String, dynamic>;
          final enrolled = data['enrolled'] as int;
          final capacity = data['capacity'] as int;
          final percentage = (enrolled / capacity * 100);

          Color barColor;
          if (percentage < 70) {
            barColor = theme.success;
          } else if (percentage < 90) {
            barColor = theme.warning;
          } else {
            barColor = theme.error;
          }

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$enrolled / $capacity',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: theme.primaryText,
                      ),
                    ),
                    Text(
                      '${percentage.toStringAsFixed(0)}%',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: barColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: percentage / 100,
                    minHeight: 4,
                    backgroundColor: theme.tertiaryBackground,
                    valueColor: AlwaysStoppedAnimation<Color>(barColor),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Acciones',
        field: 'actions',
        type: PlutoColumnType.text(),
        width: 120,
        enableSorting: false,
        enableColumnDrag: false,
        enableContextMenu: false,
        enableDropToResize: false,
        renderer: (rendererContext) {
          final session =
              rendererContext.row.cells['session']!.value as Session;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.edit_rounded,
                    size: 20,
                    color: _getTypeColor(theme, session.type),
                  ),
                  onPressed: () => _editSession(context, session),
                  tooltip: 'Editar',
                ),
                const SizedBox(width: 4),
                IconButton(
                  icon: Icon(
                    Icons.delete_rounded,
                    size: 20,
                    color: theme.error,
                  ),
                  onPressed: () => _deleteSession(context, session, theme),
                  tooltip: 'Eliminar',
                ),
              ],
            ),
          );
        },
      ),
    ];
  }

  List<PlutoRow> _buildRows(List<Session> sessions, AppTheme theme) {
    return sessions.map((session) {
      return PlutoRow(
        cells: {
          'title': PlutoCell(value: {
            'title': session.title,
            'type': session.type,
          }),
          'speaker': PlutoCell(value: session.speaker),
          'type': PlutoCell(value: {
            'type': session.type,
            'name': _getTypeName(session.type),
          }),
          'room': PlutoCell(value: session.room),
          'startTime': PlutoCell(
            value: formatDateTimeFull(session.startTime),
          ),
          'capacity': PlutoCell(value: {
            'enrolled': session.enrolled,
            'capacity': session.capacity,
          }),
          'actions': PlutoCell(value: ''),
          'session':
              PlutoCell(value: session), // Store full session for actions
        },
      );
    }).toList();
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
            Text(
              'Confirmar Eliminación',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.primaryText,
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

  String _getTypeName(SessionType type) {
    switch (type) {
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

  Color _getTypeColor(AppTheme theme, SessionType type) {
    switch (type) {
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

  IconData _getTypeIcon(SessionType type) {
    switch (type) {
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
}
