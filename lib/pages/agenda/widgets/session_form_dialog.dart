import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

import '../../../functions/date_format_event.dart';
import '../../../helpers/constants.dart';
import '../../../models/models.dart';
import '../../../providers/session_provider.dart';
import '../../../theme/theme.dart';

class SessionFormDialog extends StatefulWidget {
  final Session? session; // null = crear nueva, !null = editar existente

  const SessionFormDialog({
    Key? key,
    this.session,
  }) : super(key: key);

  @override
  State<SessionFormDialog> createState() => _SessionFormDialogState();
}

class _SessionFormDialogState extends State<SessionFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _speakerController;
  late TextEditingController _roomController;
  late TextEditingController _capacityController;
  late TextEditingController _enrolledController;
  late SessionType _selectedType;
  late DateTime _startTime;
  late int _selectedDurationMinutes;

  DateTime get _endTime =>
      _startTime.add(Duration(minutes: _selectedDurationMinutes));

  bool get isEditing => widget.session != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: widget.session?.title ?? '',
    );
    _speakerController = TextEditingController(
      text: widget.session?.speaker ?? '',
    );
    _roomController = TextEditingController(
      text: widget.session?.room ?? '',
    );
    _capacityController = TextEditingController(
      text: widget.session?.capacity.toString() ?? '100',
    );
    _enrolledController = TextEditingController(
      text: widget.session?.enrolled.toString() ?? '0',
    );
    _selectedType = widget.session?.type ?? SessionType.workshop;
    _startTime = widget.session?.startTime ??
        DateTime.now().add(const Duration(days: 1));
    _selectedDurationMinutes = widget.session != null
        ? widget.session!.endTime
            .difference(widget.session!.startTime)
            .inMinutes
        : 60;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _speakerController.dispose();
    _roomController.dispose();
    _capacityController.dispose();
    _enrolledController.dispose();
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
        width: isMobile ? double.infinity : 650,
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
                color: _getTypeColor(theme, _selectedType),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isEditing ? Icons.edit_rounded : Icons.event_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isEditing ? 'Editar Sesión' : 'Nueva Sesión',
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
                      // Tipo de Sesión
                      _buildLabel(theme, 'Tipo de Sesión'),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<SessionType>(
                        value: _selectedType,
                        dropdownColor: theme.secondaryBackground,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'Seleccione un tipo',
                          Icons.category_rounded,
                        ),
                        items: SessionType.values.map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Row(
                              children: [
                                Icon(
                                  _getTypeIcon(type),
                                  size: 18,
                                  color: _getTypeColor(theme, type),
                                ),
                                const SizedBox(width: 12),
                                Text(_getTypeName(type)),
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

                      // Título de la Sesión
                      _buildLabel(theme, 'Título de la Sesión'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _titleController,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        maxLines: 2,
                        decoration: _buildInputDecoration(
                          theme,
                          'Ej: Innovación en Cloud Computing',
                          Icons.title_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'El título es requerido';
                          }
                          if (value.trim().length < 5) {
                            return 'El título debe tener al menos 5 caracteres';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Speaker
                      _buildLabel(theme, 'Speaker / Ponente'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _speakerController,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'Ej: Dr. Ana Martínez',
                          Icons.person_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'El speaker es requerido';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Room
                      _buildLabel(theme, 'Sala / Ubicación'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _roomController,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: theme.primaryText,
                        ),
                        decoration: _buildInputDecoration(
                          theme,
                          'Ej: Sala Principal A',
                          Icons.meeting_room_rounded,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'La sala es requerida';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Capacidad y Inscritos
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel(theme, 'Capacidad'),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _capacityController,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: theme.primaryText,
                                  ),
                                  keyboardType: TextInputType.number,
                                  decoration: _buildInputDecoration(
                                    theme,
                                    '100',
                                    Icons.groups_rounded,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Requerido';
                                    }
                                    final capacity = int.tryParse(value);
                                    if (capacity == null || capacity < 1) {
                                      return 'Capacidad inválida';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel(theme, 'Inscritos'),
                                const SizedBox(height: 8),
                                TextFormField(
                                  controller: _enrolledController,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: theme.primaryText,
                                  ),
                                  keyboardType: TextInputType.number,
                                  decoration: _buildInputDecoration(
                                    theme,
                                    '0',
                                    Icons.people_rounded,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Requerido';
                                    }
                                    final enrolled = int.tryParse(value);
                                    if (enrolled == null || enrolled < 0) {
                                      return 'Valor inválido';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Fecha y Hora de Inicio
                      _buildLabel(theme, 'Fecha y Hora de Inicio'),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _selectStartTime(context, theme),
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
                                Icons.access_time_rounded,
                                size: 20,
                                color: theme.secondaryText,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  formatDateTimeFull(_startTime),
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
                      const SizedBox(height: 16),

                      // Duración
                      _buildLabel(theme, 'Duración (minutos)'),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [30, 45, 60, 90, 120].map((minutes) {
                          final isSelected =
                              _selectedDurationMinutes == minutes;
                          return InkWell(
                            onTap: () {
                              setState(() {
                                _selectedDurationMinutes = minutes;
                              });
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? _getTypeColor(theme, _selectedType)
                                        .withOpacity(0.1)
                                    : theme.primaryBackground,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isSelected
                                      ? _getTypeColor(theme, _selectedType)
                                      : theme.tertiaryBackground,
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Text(
                                '$minutes min',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? _getTypeColor(theme, _selectedType)
                                      : theme.primaryText,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),

                      // Preview de ocupación
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.primaryBackground,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: theme.tertiaryBackground,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ocupación de la Sala',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: theme.primaryText,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildOccupancyPreview(theme),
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
                    onPressed: _saveSession,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _getTypeColor(theme, _selectedType),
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
                          isEditing ? 'Actualizar' : 'Crear Sesión',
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
        borderSide:
            BorderSide(color: _getTypeColor(theme, _selectedType), width: 2),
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

  Widget _buildOccupancyPreview(AppTheme theme) {
    final capacity = int.tryParse(_capacityController.text) ?? 100;
    final enrolled = int.tryParse(_enrolledController.text) ?? 0;
    final percentage = capacity > 0 ? (enrolled / capacity * 100) : 0.0;

    Color barColor;
    if (percentage < 70) {
      barColor = theme.success;
    } else if (percentage < 90) {
      barColor = theme.warning;
    } else {
      barColor = theme.error;
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$enrolled / $capacity asistentes',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
            ),
            Text(
              '${percentage.toStringAsFixed(1)}%',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: barColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: percentage / 100,
            minHeight: 8,
            backgroundColor: theme.tertiaryBackground,
            valueColor: AlwaysStoppedAnimation<Color>(barColor),
          ),
        ),
      ],
    );
  }

  Future<void> _selectStartTime(BuildContext context, AppTheme theme) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startTime,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2026, 12, 31),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: _getTypeColor(theme, _selectedType),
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
        initialTime: TimeOfDay.fromDateTime(_startTime),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: _getTypeColor(theme, _selectedType),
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
          _startTime = DateTime(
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

  void _saveSession() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final sessionProvider = context.read<SessionProvider>();
    final capacity = int.parse(_capacityController.text);
    final enrolled = int.parse(_enrolledController.text);

    if (enrolled > capacity) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Los inscritos no pueden ser mayores que la capacidad',
            style: GoogleFonts.poppins(fontSize: 14),
          ),
          backgroundColor: AppTheme.of(context).error,
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }

    if (isEditing) {
      // Actualizar sesión existente
      final updatedSession = Session(
        id: widget.session!.id,
        title: _titleController.text.trim(),
        speaker: _speakerController.text.trim(),
        room: _roomController.text.trim(),
        type: _selectedType,
        startTime: _startTime,
        endTime: _endTime,
        capacity: capacity,
        enrolled: enrolled,
      );
      sessionProvider.updateSession(updatedSession);
    } else {
      // Crear nueva sesión
      final newSession = Session(
        id: 'SES-${const Uuid().v4().substring(0, 8).toUpperCase()}',
        title: _titleController.text.trim(),
        speaker: _speakerController.text.trim(),
        room: _roomController.text.trim(),
        type: _selectedType,
        startTime: _startTime,
        endTime: _endTime,
        capacity: capacity,
        enrolled: enrolled,
      );
      sessionProvider.addSession(newSession);
    }

    Navigator.of(context).pop();

    // Mostrar confirmación
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isEditing
              ? 'Sesión actualizada exitosamente'
              : 'Sesión creada exitosamente',
          style: GoogleFonts.poppins(fontSize: 14),
        ),
        backgroundColor: AppTheme.of(context).success,
        duration: const Duration(seconds: 3),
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
