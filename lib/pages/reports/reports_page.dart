import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:intl/intl.dart';

import '../../data/mock_data.dart';
import '../../functions/date_format_event.dart';
import '../../functions/money_format.dart';
import '../../helpers/constants.dart';
import '../../models/models.dart';
import '../../providers/ticket_provider.dart';
import '../../providers/attendee_provider.dart';
import '../../providers/session_provider.dart';
import '../../theme/theme.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({Key? key}) : super(key: key);

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  DateTime _startDate = DateTime(2026, 1, 1);
  DateTime _endDate = DateTime(2026, 1, 31);
  String _selectedMetric = 'all'; // all, tickets, revenue, attendees

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= mobileSize;
    final ticketProvider = context.watch<TicketProvider>();
    final attendeeProvider = context.watch<AttendeeProvider>();
    final sessionProvider = context.watch<SessionProvider>();

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      body: Column(
        children: [
          // Page Header with Filters
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.secondaryBackground,
              border: Border(
                bottom: BorderSide(
                  color: theme.tertiaryBackground,
                  width: 1,
                ),
              ),
            ),
            child: Column(
              children: [
                // Title Row
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [theme.primaryColor, theme.secondaryColor],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.analytics_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Reportes y Estadísticas',
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: theme.primaryText,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Análisis detallado del evento TechSummit 2026',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: theme.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Filter Controls
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    // Date Range Filter
                    _buildDateRangeFilter(theme, isMobile),

                    // Metric Selector
                    _buildMetricSelector(theme),
                  ],
                ),
              ],
            ),
          ),

          // Content Area with Charts
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Summary KPIs
                  _buildSummaryKPIs(theme, ticketProvider, attendeeProvider,
                      sessionProvider, isMobile),
                  const SizedBox(height: 24),

                  // Sales Trend Chart (Line/Area)
                  _buildSalesTrendChart(theme, isMobile),
                  const SizedBox(height: 24),

                  // Revenue Distribution (Donut Chart)
                  if (isMobile)
                    Column(
                      children: [
                        _buildRevenueDistributionChart(theme),
                        const SizedBox(height: 24),
                        _buildTicketTypeBarChart(theme),
                      ],
                    )
                  else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildRevenueDistributionChart(theme),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildTicketTypeBarChart(theme),
                        ),
                      ],
                    ),
                  const SizedBox(height: 24),

                  // Session Occupancy Chart
                  _buildSessionOccupancyChart(theme, sessionProvider, isMobile),
                  const SizedBox(height: 24),

                  // Attendance Timeline (Area Chart)
                  _buildAttendanceTimelineChart(
                      theme, attendeeProvider, isMobile),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateRangeFilter(AppTheme theme, bool isMobile) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: theme.primaryBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: theme.tertiaryBackground,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.date_range_rounded, color: theme.secondaryText, size: 20),
          const SizedBox(width: 8),
          InkWell(
            onTap: () => _selectDateRange(context, theme),
            child: Text(
              '${DateFormat('dd/MM/yy').format(_startDate)} - ${DateFormat('dd/MM/yy').format(_endDate)}',
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricSelector(AppTheme theme) {
    final metrics = [
      {'value': 'all', 'label': 'Todo', 'icon': Icons.grid_view_rounded},
      {
        'value': 'tickets',
        'label': 'Tickets',
        'icon': Icons.confirmation_number_rounded
      },
      {
        'value': 'revenue',
        'label': 'Ingresos',
        'icon': Icons.attach_money_rounded
      },
      {
        'value': 'attendees',
        'label': 'Asistentes',
        'icon': Icons.people_rounded
      },
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: metrics.map((metric) {
        final isSelected = _selectedMetric == metric['value'];
        return InkWell(
          onTap: () {
            setState(() {
              _selectedMetric = metric['value'] as String;
            });
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? theme.primaryColor.withOpacity(0.15)
                  : theme.primaryBackground,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color:
                    isSelected ? theme.primaryColor : theme.tertiaryBackground,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  metric['icon'] as IconData,
                  size: 16,
                  color: isSelected ? theme.primaryColor : theme.secondaryText,
                ),
                const SizedBox(width: 6),
                Text(
                  metric['label'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: isSelected ? theme.primaryColor : theme.primaryText,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSummaryKPIs(
    AppTheme theme,
    TicketProvider ticketProvider,
    AttendeeProvider attendeeProvider,
    SessionProvider sessionProvider,
    bool isMobile,
  ) {
    final totalRevenue = ticketProvider.tickets
        .fold<double>(0, (sum, ticket) => sum + ticket.price);
    final totalTickets = ticketProvider.tickets.length;
    final totalAttendees = attendeeProvider.attendees.length;
    final avgTicketPrice = totalTickets > 0 ? totalRevenue / totalTickets : 0.0;

    final kpis = [
      {
        'title': 'Ingresos Totales',
        'value': moneyFormat(totalRevenue),
        'icon': Icons.attach_money_rounded,
        'color': theme.success,
      },
      {
        'title': 'Tickets Vendidos',
        'value': totalTickets.toString(),
        'icon': Icons.confirmation_number_rounded,
        'color': theme.primaryColor,
      },
      {
        'title': 'Asistentes',
        'value': totalAttendees.toString(),
        'icon': Icons.people_rounded,
        'color': theme.secondaryColor,
      },
      {
        'title': 'Precio Promedio',
        'value': moneyFormat(avgTicketPrice),
        'icon': Icons.analytics_rounded,
        'color': theme.tertiaryColor,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isMobile ? 2 : 4,
        childAspectRatio: isMobile ? 1.3 : 1.5,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: kpis.length,
      itemBuilder: (context, index) {
        final kpi = kpis[index];
        return Container(
          padding: const EdgeInsets.all(16),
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                kpi['icon'] as IconData,
                size: 32,
                color: kpi['color'] as Color,
              ),
              const SizedBox(height: 12),
              Text(
                kpi['value'] as String,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: theme.primaryText,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                kpi['title'] as String,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: theme.secondaryText,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSalesTrendChart(AppTheme theme, bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.trending_up_rounded,
                color: theme.primaryColor,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Tendencia de Ventas Diarias',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: isMobile ? 250 : 300,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
                majorGridLines: const MajorGridLines(width: 0),
              ),
              primaryYAxis: NumericAxis(
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
              ),
              plotAreaBorderWidth: 0,
              tooltipBehavior: TooltipBehavior(
                enable: true,
                format: 'point.x: point.y tickets',
              ),
              series: <CartesianSeries>[
                AreaSeries<DailySales, String>(
                  dataSource: mockDailySales,
                  xValueMapper: (DailySales sales, _) =>
                      DateFormat('dd/MM').format(sales.date),
                  yValueMapper: (DailySales sales, _) =>
                      sales.ticketsSold.toDouble(),
                  color: theme.primaryColor.withOpacity(0.3),
                  borderColor: theme.primaryColor,
                  borderWidth: 3,
                  markerSettings: MarkerSettings(
                    isVisible: true,
                    color: theme.primaryColor,
                    borderColor: Colors.white,
                    borderWidth: 2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRevenueDistributionChart(AppTheme theme) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.pie_chart_rounded,
                color: theme.secondaryColor,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Distribución de Ingresos',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            child: SfCircularChart(
              legend: Legend(
                isVisible: true,
                position: LegendPosition.bottom,
                textStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.primaryText,
                ),
              ),
              tooltipBehavior: TooltipBehavior(
                enable: true,
                format: 'point.x: \$point.y',
              ),
              series: <CircularSeries>[
                DoughnutSeries<TicketTypeDistribution, String>(
                  dataSource: mockTicketTypeDistribution,
                  xValueMapper: (TicketTypeDistribution data, _) => data.type,
                  yValueMapper: (TicketTypeDistribution data, _) =>
                      data.revenue,
                  pointColorMapper: (TicketTypeDistribution data, _) =>
                      data.color,
                  dataLabelSettings: DataLabelSettings(
                    isVisible: true,
                    labelPosition: ChartDataLabelPosition.outside,
                    textStyle: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                  ),
                  dataLabelMapper: (TicketTypeDistribution data, _) =>
                      '\$${data.revenue.toStringAsFixed(0)}',
                  innerRadius: '60%',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketTypeBarChart(AppTheme theme) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.bar_chart_rounded,
                color: theme.tertiaryColor,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Tickets por Tipo',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
                majorGridLines: const MajorGridLines(width: 0),
              ),
              primaryYAxis: NumericAxis(
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
              ),
              plotAreaBorderWidth: 0,
              tooltipBehavior: TooltipBehavior(
                enable: true,
                format: 'point.x: point.y tickets',
              ),
              series: <CartesianSeries>[
                ColumnSeries<TicketTypeDistribution, String>(
                  dataSource: mockTicketTypeDistribution,
                  xValueMapper: (TicketTypeDistribution data, _) => data.type,
                  yValueMapper: (TicketTypeDistribution data, _) =>
                      data.count.toDouble(),
                  pointColorMapper: (TicketTypeDistribution data, _) =>
                      data.color,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                  dataLabelSettings: DataLabelSettings(
                    isVisible: true,
                    textStyle: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSessionOccupancyChart(
    AppTheme theme,
    SessionProvider sessionProvider,
    bool isMobile,
  ) {
    final sessions = sessionProvider.sessions.take(8).toList();

    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.event_seat_rounded,
                color: theme.alternate,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Ocupación de Sesiones',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: isMobile ? 300 : 350,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(
                labelStyle: GoogleFonts.poppins(
                  fontSize: 10,
                  color: theme.secondaryText,
                ),
                majorGridLines: const MajorGridLines(width: 0),
                labelRotation: -45,
              ),
              primaryYAxis: NumericAxis(
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                maximum: 100,
                labelFormat: '{value}%',
              ),
              plotAreaBorderWidth: 0,
              tooltipBehavior: TooltipBehavior(
                enable: true,
                format: 'point.x\nOcupación: point.y%',
              ),
              series: <CartesianSeries>[
                BarSeries<Session, String>(
                  dataSource: sessions,
                  xValueMapper: (Session session, _) =>
                      session.title.length > 20
                          ? '${session.title.substring(0, 20)}...'
                          : session.title,
                  yValueMapper: (Session session, _) => session.occupancyRate,
                  pointColorMapper: (Session session, _) {
                    if (session.occupancyRate >= 90) return theme.error;
                    if (session.occupancyRate >= 70) return theme.warning;
                    return theme.success;
                  },
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                  dataLabelSettings: DataLabelSettings(
                    isVisible: true,
                    textStyle: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryText,
                    ),
                    labelAlignment: ChartDataLabelAlignment.outer,
                  ),
                  dataLabelMapper: (Session session, _) =>
                      '${session.occupancyRate.toStringAsFixed(0)}%',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceTimelineChart(
    AppTheme theme,
    AttendeeProvider attendeeProvider,
    bool isMobile,
  ) {
    // Crear datos acumulativos de registros por día
    final attendees = attendeeProvider.attendees;
    final Map<String, int> dailyCounts = {};

    for (var attendee in attendees) {
      final dateKey = DateFormat('dd/MM').format(attendee.registrationDate);
      dailyCounts[dateKey] = (dailyCounts[dateKey] ?? 0) + 1;
    }

    // Convertir a lista acumulativa
    final sortedKeys = dailyCounts.keys.toList()..sort();
    int cumulative = 0;
    final cumulativeData = sortedKeys.map((key) {
      cumulative += dailyCounts[key]!;
      return {'date': key, 'count': cumulative};
    }).toList();

    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.timeline_rounded,
                color: theme.success,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Registros Acumulativos de Asistentes',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: isMobile ? 250 : 300,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
                majorGridLines: const MajorGridLines(width: 0),
              ),
              primaryYAxis: NumericAxis(
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
              ),
              plotAreaBorderWidth: 0,
              tooltipBehavior: TooltipBehavior(
                enable: true,
                format: 'point.x: point.y registros',
              ),
              series: <CartesianSeries>[
                SplineAreaSeries<Map<String, dynamic>, String>(
                  dataSource: cumulativeData,
                  xValueMapper: (data, _) => data['date'] as String,
                  yValueMapper: (data, _) => (data['count'] as int).toDouble(),
                  color: theme.success.withOpacity(0.3),
                  borderColor: theme.success,
                  borderWidth: 3,
                  markerSettings: MarkerSettings(
                    isVisible: true,
                    color: theme.success,
                    borderColor: Colors.white,
                    borderWidth: 2,
                  ),
                  splineType: SplineType.natural,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDateRange(BuildContext context, AppTheme theme) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2026, 12, 31),
      initialDateRange: DateTimeRange(start: _startDate, end: _endDate),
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
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }
}
