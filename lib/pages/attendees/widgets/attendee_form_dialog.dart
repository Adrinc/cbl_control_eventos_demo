import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../../functions/date_format_event.dart';
import '../../../helpers/constants.dart';
import '../../../models/models.dart';
import '../../../providers/attendee_provider.dart';
import '../../../theme/theme.dart';

class AttendeeFormDialog extends StatefulWidget {
  final Attendee? attendee; // null = crear nuevo, !null = editar existente

  const AttendeeFormDialog({
    Key? key,
    this.attendee,
  }) : super(key: key);

  @override
  State<AttendeeFormDialog> createState() => _AttendeeFormDialogState();
}

class _AttendeeFormDialogState extends State<AttendeeFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _companyController;
  late TextEditingController _ticketTypeController;
  late bool _checkedIn;
  late DateTime _registrationDate;
  DateTime? _checkInTime;

  bool get isEditing => widget.attendee != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.attendee?.name ?? '',
    );
    _emailController = TextEditingController(
      text: widget.attendee?.email ?? '',
    );
    _companyController = TextEditingController(
      text: widget.attendee?.company ?? '',
    );
    _ticketTypeController = TextEditingController(
      text: widget.attendee?.ticketType ?? 'General',
    );
    _checkedIn = widget.attendee?.checkedIn ?? false;
    _registrationDate = widget.attendee?.registrationDate ?? DateTime.now();
    _checkInTime = widget.attendee?.checkInTime;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    _ticketTypeController.dispose();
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
                color: theme.secondaryColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isEditing ? Icons.edit_rounded : Icons.person_add_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isEditing ? 'Editar Asistente' : 'Nuevo Asistente',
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
                      // Nombre Completo
                      _buildLabel(theme, 'Nombre Completo'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameController,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'Ej: María Fernanda López',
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

                      // Email
                      _buildLabel(theme, 'Email'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _emailController,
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
                          'Ej: InnovaTech Solutions',
                          Icons.business_rounded,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Tipo de Ticket
                      _buildLabel(theme, 'Tipo de Ticket'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _ticketTypeController,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'General, VIP, Estudiante',
                          Icons.confirmation_number_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'El tipo de ticket es requerido';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Fecha de Registro
                      _buildLabel(theme, 'Fecha de Registro'),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _selectRegistrationDate(context, theme),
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
                                  formatDateTimeFull(_registrationDate),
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

                      // Check-in Section
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: _checkedIn
                              ? theme.success.withOpacity(0.1)
                              : theme.warning.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: _checkedIn
                                ? theme.success.withOpacity(0.3)
                                : theme.warning.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  _checkedIn
                                      ? Icons.check_circle_rounded
                                      : Icons.pending_rounded,
                                  color: _checkedIn
                                      ? theme.success
                                      : theme.warning,
                                  size: 24,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _checkedIn
                                            ? 'Check-in Realizado'
                                            : 'Check-in Pendiente',
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: theme.primaryText,
                                        ),
                                      ),
                                      if (_checkedIn && _checkInTime != null)
                                        Text(
                                          formatDateTimeFull(_checkInTime!),
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            color: theme.secondaryText,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Switch(
                                  value: _checkedIn,
                                  onChanged: (value) {
                                    setState(() {
                                      _checkedIn = value;
                                      if (value) {
                                        _checkInTime = DateTime.now();
                                      } else {
                                        _checkInTime = null;
                                      }
                                    });
                                  },
                                  activeColor: theme.success,
                                ),
                              ],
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
                    onPressed: _saveAttendee,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.secondaryColor,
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
                          isEditing ? 'Actualizar' : 'Crear Asistente',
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
        borderSide: BorderSide(color: theme.secondaryColor, width: 2),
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

  Future<void> _selectRegistrationDate(
      BuildContext context, AppTheme theme) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _registrationDate,
      firstDate: DateTime(2025),
      lastDate: DateTime(2027),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: theme.secondaryColor,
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
        initialTime: TimeOfDay.fromDateTime(_registrationDate),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: theme.secondaryColor,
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
          _registrationDate = DateTime(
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

  void _saveAttendee() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final attendeeProvider = context.read<AttendeeProvider>();

    if (isEditing) {
      // Actualizar asistente existente
      final updatedAttendee = Attendee(
        id: widget.attendee!.id,
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        company: _companyController.text.trim().isEmpty
            ? null
            : _companyController.text.trim(),
        ticketType: _ticketTypeController.text.trim(),
        registrationDate: _registrationDate,
        checkedIn: _checkedIn,
        checkInTime: _checkInTime,
      );
      attendeeProvider.updateAttendee(updatedAttendee);
    } else {
      // Crear nuevo asistente
      final newAttendee = Attendee(
        id: 'ATT-${const Uuid().v4().substring(0, 8).toUpperCase()}',
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        company: _companyController.text.trim().isEmpty
            ? null
            : _companyController.text.trim(),
        ticketType: _ticketTypeController.text.trim(),
        registrationDate: _registrationDate,
        checkedIn: _checkedIn,
        checkInTime: _checkInTime,
      );
      attendeeProvider.addAttendee(newAttendee);
    }

    Navigator.of(context).pop();

    // Mostrar confirmación
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEditing
              ? 'Asistente actualizado exitosamente'
              : 'Asistente registrado exitosamente',
          style: GoogleFonts.poppins(fontSize: 14),
        ),
        backgroundColor: AppTheme.of(context).success,
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
