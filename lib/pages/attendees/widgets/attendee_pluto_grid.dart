import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';

import '../../../functions/date_format_event.dart';
import '../../../models/models.dart';
import '../../../providers/attendee_provider.dart';
import '../../../theme/theme.dart';
import 'attendee_form_dialog.dart';

class AttendeePlutoGrid extends StatefulWidget {
  const AttendeePlutoGrid({Key? key}) : super(key: key);

  @override
  State<AttendeePlutoGrid> createState() => _AttendeePlutoGridState();
}

class _AttendeePlutoGridState extends State<AttendeePlutoGrid> {
  late PlutoGridStateManager stateManager;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final themeMode = Theme.of(context).brightness;
    final attendeeProvider = context.watch<AttendeeProvider>();
    final attendees = attendeeProvider.attendees;

    final columns = _buildColumns(theme);
    final rows = _buildRows(attendees, theme);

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
          key: ValueKey('attendees_grid_$themeMode'),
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
                final attendeeProvider = context.read<AttendeeProvider>();
                final attendees = attendeeProvider.attendees;
                final allRows = _buildRows(attendees, theme);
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
              activatedColor: theme.secondaryColor.withOpacity(0.1),
              checkedColor: theme.secondaryColor.withOpacity(0.3),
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
              activatedBorderColor: theme.secondaryColor,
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
        title: 'Nombre',
        field: 'name',
        type: PlutoColumnType.text(),
        width: 200,
        enableColumnDrag: false,
        enableRowDrag: false,
        enableRowChecked: false,
        renderer: (rendererContext) {
          final data = rendererContext.cell.value as Map<String, String>;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        theme.primaryColor,
                        theme.secondaryColor,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Center(
                    child: Text(
                      data['initial']!,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    data['name']!,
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
          );
        },
      ),
      PlutoColumn(
        title: 'Email',
        field: 'email',
        type: PlutoColumnType.text(),
        width: 220,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Icon(
                  Icons.email_rounded,
                  size: 16,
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
        title: 'Empresa',
        field: 'company',
        type: PlutoColumnType.text(),
        width: 180,
        renderer: (rendererContext) {
          final company = rendererContext.cell.value.toString();
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: company.isEmpty
                ? Text(
                    'Sin empresa',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: theme.secondaryText.withOpacity(0.5),
                    ),
                  )
                : Row(
                    children: [
                      Icon(
                        Icons.business_rounded,
                        size: 14,
                        color: theme.secondaryText,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          company,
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
        title: 'Tipo Ticket',
        field: 'ticketType',
        type: PlutoColumnType.text(),
        width: 130,
        renderer: (rendererContext) {
          final ticketType = rendererContext.cell.value.toString();
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.tertiaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: theme.tertiaryColor.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                ticketType,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: theme.tertiaryColor,
                ),
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Check-in',
        field: 'checkedIn',
        type: PlutoColumnType.text(),
        width: 140,
        renderer: (rendererContext) {
          final data = rendererContext.cell.value as Map<String, dynamic>;
          final attendee =
              rendererContext.row.cells['attendee']!.value as Attendee;
          final checkedIn = data['checkedIn'] as bool;

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.center,
            child: InkWell(
              onTap: () {
                context.read<AttendeeProvider>().toggleCheckIn(attendee.id);
              },
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: checkedIn
                      ? theme.success.withOpacity(0.1)
                      : theme.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      checkedIn
                          ? Icons.check_circle_rounded
                          : Icons.pending_rounded,
                      size: 16,
                      color: checkedIn ? theme.success : theme.warning,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      checkedIn ? 'Check-in' : 'Pendiente',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: checkedIn ? theme.success : theme.warning,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Fecha Registro',
        field: 'registrationDate',
        type: PlutoColumnType.text(),
        width: 180,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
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
        title: 'Acciones',
        field: 'actions',
        type: PlutoColumnType.text(),
        width: 120,
        enableSorting: false,
        enableColumnDrag: false,
        enableContextMenu: false,
        enableDropToResize: false,
        renderer: (rendererContext) {
          final attendee =
              rendererContext.row.cells['attendee']!.value as Attendee;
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
                    color: theme.secondaryColor,
                  ),
                  onPressed: () => _editAttendee(context, attendee),
                  tooltip: 'Editar',
                ),
                const SizedBox(width: 4),
                IconButton(
                  icon: Icon(
                    Icons.delete_rounded,
                    size: 20,
                    color: theme.error,
                  ),
                  onPressed: () => _deleteAttendee(context, attendee, theme),
                  tooltip: 'Eliminar',
                ),
              ],
            ),
          );
        },
      ),
    ];
  }

  List<PlutoRow> _buildRows(List<Attendee> attendees, AppTheme theme) {
    return attendees.map((attendee) {
      return PlutoRow(
        cells: {
          'name': PlutoCell(value: {
            'name': attendee.name,
            'initial': attendee.name.substring(0, 1).toUpperCase(),
          }),
          'email': PlutoCell(value: attendee.email),
          'company': PlutoCell(value: attendee.company ?? ''),
          'ticketType': PlutoCell(value: attendee.ticketType),
          'checkedIn': PlutoCell(value: {
            'checkedIn': attendee.checkedIn,
          }),
          'registrationDate': PlutoCell(
            value: formatDateTimeFull(attendee.registrationDate),
          ),
          'actions': PlutoCell(value: ''),
          'attendee':
              PlutoCell(value: attendee), // Store full attendee for actions
        },
      );
    }).toList();
  }

  void _editAttendee(BuildContext context, Attendee attendee) {
    showDialog(
      context: context,
      builder: (context) => AttendeeFormDialog(attendee: attendee),
    );
  }

  void _deleteAttendee(
      BuildContext context, Attendee attendee, AppTheme theme) {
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
          '¿Está seguro de eliminar al asistente ${attendee.name}?\n\nEsta acción no se puede deshacer.',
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
              context.read<AttendeeProvider>().deleteAttendee(attendee.id);
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Asistente eliminado exitosamente',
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
