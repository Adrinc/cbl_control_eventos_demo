import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';

import '../../../functions/date_format_event.dart';
import '../../../models/models.dart';
import '../../../providers/ticket_provider.dart';
import '../../../theme/theme.dart';
import 'ticket_form_dialog.dart';

class TicketPlutoGrid extends StatefulWidget {
  const TicketPlutoGrid({Key? key}) : super(key: key);

  @override
  State<TicketPlutoGrid> createState() => _TicketPlutoGridState();
}

class _TicketPlutoGridState extends State<TicketPlutoGrid> {
  late PlutoGridStateManager stateManager;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final themeMode = Theme.of(context).brightness;
    final ticketProvider = context.watch<TicketProvider>();
    final tickets = ticketProvider.tickets;

    final columns = _buildColumns(theme);
    final rows = _buildRows(tickets, theme);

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
          key: ValueKey('tickets_grid_$themeMode'),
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
                final allRows = _buildRows(tickets, theme);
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
              activatedColor: theme.primaryColor.withOpacity(0.1),
              checkedColor: theme.primaryColor.withOpacity(0.3),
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
              activatedBorderColor: theme.primaryColor,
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
        title: 'ID',
        field: 'id',
        type: PlutoColumnType.text(),
        width: 150,
        enableColumnDrag: false,
        enableRowDrag: false,
        enableRowChecked: false,
        renderer: (rendererContext) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Icon(
                  Icons.confirmation_number_rounded,
                  size: 16,
                  color: theme.secondaryText,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    rendererContext.cell.value.toString(),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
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
        title: 'Asistente',
        field: 'attendee',
        type: PlutoColumnType.text(),
        width: 220,
        renderer: (rendererContext) {
          final data = rendererContext.cell.value as Map<String, String>;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['name']!,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: theme.primaryText,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  data['email']!,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: theme.secondaryText,
                  ),
                  overflow: TextOverflow.ellipsis,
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
          final typeData = rendererContext.cell.value as Map<String, dynamic>;
          final type = typeData['type'] as TicketType;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getTicketTypeColor(theme, type).withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: _getTicketTypeColor(theme, type).withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                typeData['name'] as String,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _getTicketTypeColor(theme, type),
                ),
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Precio',
        field: 'price',
        type: PlutoColumnType.number(),
        width: 120,
        renderer: (rendererContext) {
          final price = rendererContext.cell.value is int
              ? (rendererContext.cell.value as int).toDouble()
              : rendererContext.cell.value as double;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerRight,
            child: Text(
              '\$${price.toStringAsFixed(2)}',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Estado',
        field: 'status',
        type: PlutoColumnType.text(),
        width: 130,
        renderer: (rendererContext) {
          final statusData = rendererContext.cell.value as Map<String, dynamic>;
          final status = statusData['status'] as TicketStatus;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getStatusColor(theme, status).withOpacity(0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _getStatusIcon(status),
                    size: 14,
                    color: _getStatusColor(theme, status),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    statusData['name'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _getStatusColor(theme, status),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Fecha de Compra',
        field: 'purchaseDate',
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
          final ticket = rendererContext.row.cells['ticket']!.value as Ticket;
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
                    color: theme.primaryColor,
                  ),
                  onPressed: () => _editTicket(context, ticket),
                  tooltip: 'Editar',
                ),
                const SizedBox(width: 4),
                IconButton(
                  icon: Icon(
                    Icons.delete_rounded,
                    size: 20,
                    color: theme.error,
                  ),
                  onPressed: () => _deleteTicket(context, ticket, theme),
                  tooltip: 'Eliminar',
                ),
              ],
            ),
          );
        },
      ),
    ];
  }

  List<PlutoRow> _buildRows(List<Ticket> tickets, AppTheme theme) {
    return tickets.map((ticket) {
      return PlutoRow(
        cells: {
          'id': PlutoCell(value: ticket.id),
          'attendee': PlutoCell(value: {
            'name': ticket.attendeeName,
            'email': ticket.attendeeEmail,
          }),
          'type': PlutoCell(value: {
            'type': ticket.type,
            'name': _getTicketTypeName(ticket.type),
          }),
          'price': PlutoCell(value: ticket.price),
          'status': PlutoCell(value: {
            'status': ticket.status,
            'name': _getStatusName(ticket.status),
          }),
          'purchaseDate': PlutoCell(
            value: formatDateTimeFull(ticket.purchaseDate),
          ),
          'actions': PlutoCell(value: ''),
          'ticket': PlutoCell(value: ticket), // Store full ticket for actions
        },
      );
    }).toList();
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

  String _getTicketTypeName(TicketType type) {
    switch (type) {
      case TicketType.general:
        return 'General';
      case TicketType.vip:
        return 'VIP';
      case TicketType.student:
        return 'Estudiante';
    }
  }

  Color _getTicketTypeColor(AppTheme theme, TicketType type) {
    switch (type) {
      case TicketType.general:
        return theme.tertiaryColor;
      case TicketType.vip:
        return theme.primaryColor;
      case TicketType.student:
        return theme.secondaryColor;
    }
  }

  String _getStatusName(TicketStatus status) {
    switch (status) {
      case TicketStatus.paid:
        return 'Pagado';
      case TicketStatus.pending:
        return 'Pendiente';
      case TicketStatus.cancelled:
        return 'Cancelado';
    }
  }

  Color _getStatusColor(AppTheme theme, TicketStatus status) {
    switch (status) {
      case TicketStatus.paid:
        return theme.success;
      case TicketStatus.pending:
        return theme.warning;
      case TicketStatus.cancelled:
        return theme.error;
    }
  }

  IconData _getStatusIcon(TicketStatus status) {
    switch (status) {
      case TicketStatus.paid:
        return Icons.check_circle_rounded;
      case TicketStatus.pending:
        return Icons.pending_rounded;
      case TicketStatus.cancelled:
        return Icons.cancel_rounded;
    }
  }
}
