import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../../functions/date_format_event.dart';
import '../../../helpers/constants.dart';
import '../../../models/models.dart';
import '../../../providers/ticket_provider.dart';
import '../../../theme/theme.dart';

class TicketFormDialog extends StatefulWidget {
  final Ticket? ticket; // null = crear nuevo, !null = editar existente

  const TicketFormDialog({
    Key? key,
    this.ticket,
  }) : super(key: key);

  @override
  State<TicketFormDialog> createState() => _TicketFormDialogState();
}

class _TicketFormDialogState extends State<TicketFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _attendeeNameController;
  late TextEditingController _attendeeEmailController;
  late TextEditingController _companyController;
  late TicketType _selectedType;
  late TicketStatus _selectedStatus;
  late DateTime _selectedDate;

  bool get isEditing => widget.ticket != null;

  @override
  void initState() {
    super.initState();
    _attendeeNameController = TextEditingController(
      text: widget.ticket?.attendeeName ?? '',
    );
    _attendeeEmailController = TextEditingController(
      text: widget.ticket?.attendeeEmail ?? '',
    );
    _companyController = TextEditingController(
      text: widget.ticket?.company ?? '',
    );
    _selectedType = widget.ticket?.type ?? TicketType.general;
    _selectedStatus = widget.ticket?.status ?? TicketStatus.pending;
    _selectedDate = widget.ticket?.purchaseDate ?? DateTime.now();
  }

  @override
  void dispose() {
    _attendeeNameController.dispose();
    _attendeeEmailController.dispose();
    _companyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= mobileSize;

    return Dialog(
      backgroundColor: theme.secondaryBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: isMobile ? double.infinity : 600,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.primaryColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isEditing ? Icons.edit_rounded : Icons.add_circle_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isEditing ? 'Editar Ticket' : 'Nuevo Ticket',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                  ),
                ],
              ),
            ),

            // Form Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nombre del Asistente
                      _buildLabel(theme, 'Nombre del Asistente'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _attendeeNameController,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'Ej: Carlos Méndez Rivera',
                          Icons.person_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'El nombre es requerido';
                          }
                          if (value.trim().length < 3) {
                            return 'El nombre debe tener al menos 3 caracteres';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Email del Asistente
                      _buildLabel(theme, 'Email del Asistente'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _attendeeEmailController,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        keyboardType: TextInputType.emailAddress,
                        decoration: _buildInputDecoration(
                          theme,
                          'correo@ejemplo.com',
                          Icons.email_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'El email es requerido';
                          }
                          final emailRegex = RegExp(
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                          );
                          if (!emailRegex.hasMatch(value.trim())) {
                            return 'Ingrese un email válido';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Empresa (Opcional)
                      _buildLabel(theme, 'Empresa (Opcional)'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _companyController,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'Ej: TechCorp México',
                          Icons.business_rounded,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Tipo de Ticket
                      _buildLabel(theme, 'Tipo de Ticket'),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<TicketType>(
                        value: _selectedType,
                        dropdownColor: theme.secondaryBackground,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'Seleccione un tipo',
                          Icons.confirmation_number_rounded,
                        ),
                        items: TicketType.values.map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.local_offer_rounded,
                                  size: 16,
                                  color: _getTicketTypeColor(theme, type),
                                ),
                                const SizedBox(width: 8),
                                Text(_getTicketTypeName(type)),
                                const SizedBox(width: 8),
                                Text(
                                  '- \$${type.price.toStringAsFixed(0)}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: theme.secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _selectedType = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // Estado del Ticket
                      _buildLabel(theme, 'Estado del Ticket'),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<TicketStatus>(
                        value: _selectedStatus,
                        dropdownColor: theme.secondaryBackground,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'Seleccione un estado',
                          Icons.info_rounded,
                        ),
                        items: TicketStatus.values.map((status) {
                          return DropdownMenuItem(
                            value: status,
                            child: Row(
                              children: [
                                Icon(
                                  Icons.circle,
                                  size: 12,
                                  color: _getStatusColor(theme, status),
                                ),
                                const SizedBox(width: 8),
                                Text(_getStatusName(status)),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _selectedStatus = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // Fecha de Compra
                      _buildLabel(theme, 'Fecha de Compra'),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _selectDate(context, theme),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: theme.primaryBackground,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: theme.tertiaryBackground,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_today_rounded,
                                size: 20,
                                color: theme.secondaryText,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  formatDateTimeFull(_selectedDate),
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: theme.primaryText,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.arrow_drop_down_rounded,
                                color: theme.secondaryText,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Price Preview
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: theme.primaryColor.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Precio del Ticket:',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: theme.primaryText,
                              ),
                            ),
                            Text(
                              '\$${_selectedType.price.toStringAsFixed(2)}',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: theme.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Footer Actions
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.tertiaryBackground,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      'Cancelar',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: theme.secondaryText,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _saveTicket,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isEditing ? 'Actualizar' : 'Crear Ticket',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(AppTheme theme, String label) {
    return Text(
      label,
      style: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: theme.primaryText,
      ),
    );
  }

  InputDecoration _buildInputDecoration(
    AppTheme theme,
    String hint,
    IconData icon,
  ) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.poppins(
        fontSize: 14,
        color: theme.secondaryText,
      ),
      prefixIcon: Icon(icon, color: theme.secondaryText, size: 20),
      filled: true,
      fillColor: theme.primaryBackground,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.tertiaryBackground),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.tertiaryBackground),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: theme.error, width: 2),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, AppTheme theme) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2025),
      lastDate: DateTime(2027),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: theme.primaryColor,
              onPrimary: Colors.white,
              surface: theme.secondaryBackground,
              onSurface: theme.primaryText,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDate),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: theme.primaryColor,
                onPrimary: Colors.white,
                surface: theme.secondaryBackground,
                onSurface: theme.primaryText,
              ),
            ),
            child: child!,
          );
        },
      );

      if (time != null) {
        setState(() {
          _selectedDate = DateTime(
            picked.year,
            picked.month,
            picked.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  void _saveTicket() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final ticketProvider = context.read<TicketProvider>();

    if (isEditing) {
      // Actualizar ticket existente
      final updatedTicket = Ticket(
        id: widget.ticket!.id,
        attendeeName: _attendeeNameController.text.trim(),
        attendeeEmail: _attendeeEmailController.text.trim(),
        type: _selectedType,
        price: _selectedType.price,
        status: _selectedStatus,
        purchaseDate: _selectedDate,
        company: _companyController.text.trim().isEmpty
            ? null
            : _companyController.text.trim(),
      );
      ticketProvider.updateTicket(updatedTicket);
    } else {
      // Crear nuevo ticket
      final newTicket = Ticket(
        id: 'TKT-${_selectedType.name.toUpperCase()}-${const Uuid().v4().substring(0, 8)}',
        attendeeName: _attendeeNameController.text.trim(),
        attendeeEmail: _attendeeEmailController.text.trim(),
        type: _selectedType,
        price: _selectedType.price,
        status: _selectedStatus,
        purchaseDate: _selectedDate,
        company: _companyController.text.trim().isEmpty
            ? null
            : _companyController.text.trim(),
      );
      ticketProvider.addTicket(newTicket);
    }

    Navigator.of(context).pop();

    // Mostrar confirmación
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEditing
              ? 'Ticket actualizado exitosamente'
              : 'Ticket creado exitosamente',
          style: GoogleFonts.poppins(fontSize: 14),
        ),
        backgroundColor: AppTheme.of(context).success,
        duration: const Duration(seconds: 3),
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
}
