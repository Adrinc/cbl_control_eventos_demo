import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'package:intl/intl.dart';

import '../../data/mock_data.dart';
import '../../functions/date_format_event.dart';
import '../../helpers/constants.dart';
import '../../models/models.dart';
import '../../providers/attendee_provider.dart';
import '../../providers/session_provider.dart';
import '../../providers/ticket_provider.dart';
import '../../theme/theme.dart';
import '../../widgets/kpi_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= mobileSize;
    final ticketProvider = context.watch<TicketProvider>();
    final attendeeProvider = context.watch<AttendeeProvider>();
    final sessionProvider = context.watch<SessionProvider>();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // KPIs Section
          _buildKPISection(
            theme,
            isMobile,
            ticketProvider,
            attendeeProvider,
            sessionProvider,
          ),
          const SizedBox(height: 24),

          // Charts Row
          if (isMobile)
            Column(
              children: [
                _buildSalesChart(theme),
                const SizedBox(height: 20),
                _buildTicketDistributionChart(theme, ticketProvider),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: _buildSalesChart(theme),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildTicketDistributionChart(theme, ticketProvider),
                ),
              ],
            ),
          const SizedBox(height: 24),

          // Bottom Section: Upcoming Sessions + Recent Registrations
          if (isMobile)
            Column(
              children: [
                _buildUpcomingSessions(theme, sessionProvider),
                const SizedBox(height: 20),
                _buildRecentRegistrations(theme, attendeeProvider),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildUpcomingSessions(theme, sessionProvider),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildRecentRegistrations(theme, attendeeProvider),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildKPISection(
    AppTheme theme,
    bool isMobile,
    TicketProvider ticketProvider,
    AttendeeProvider attendeeProvider,
    SessionProvider sessionProvider,
  ) {
    final totalTickets = ticketProvider.tickets.length;
    final totalRevenue = ticketProvider.totalRevenue;
    final totalAttendees = attendeeProvider.attendees.length;
    final checkInRate = attendeeProvider.checkInRate;

    if (isMobile) {
      return Column(
        children: [
          KpiCard(
            title: 'Tickets Vendidos',
            value: totalTickets.toString(),
            icon: Icons.confirmation_number_rounded,
            iconColor: theme.primaryColor,
            subtitle: 'Total registrados',
            trend: '+12%',
            isPositiveTrend: true,
          ),
          const SizedBox(height: 12),
          KpiCard(
            title: 'Ingresos Totales',
            value: '\$${(totalRevenue / 1000).toStringAsFixed(1)}K',
            icon: Icons.payments_rounded,
            iconColor: theme.secondaryColor,
            subtitle: 'Revenue generado',
            trend: '+18%',
            isPositiveTrend: true,
          ),
          const SizedBox(height: 12),
          KpiCard(
            title: 'Asistentes',
            value: totalAttendees.toString(),
            icon: Icons.people_rounded,
            iconColor: theme.tertiaryColor,
            subtitle: 'Registros confirmados',
            trend: '+8%',
            isPositiveTrend: true,
          ),
          const SizedBox(height: 12),
          KpiCard(
            title: 'Check-in Rate',
            value: '${checkInRate.toStringAsFixed(1)}%',
            icon: Icons.check_circle_rounded,
            iconColor: theme.success,
            subtitle: 'Asistencia actual',
            trend: checkInRate >= 70 ? '+5%' : '-2%',
            isPositiveTrend: checkInRate >= 70,
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: KpiCard(
            title: 'Tickets Vendidos',
            value: totalTickets.toString(),
            icon: Icons.confirmation_number_rounded,
            iconColor: theme.primaryColor,
            subtitle: 'Total registrados',
            trend: '+12%',
            isPositiveTrend: true,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: KpiCard(
            title: 'Ingresos Totales',
            value: '\$${(totalRevenue / 1000).toStringAsFixed(1)}K',
            icon: Icons.payments_rounded,
            iconColor: theme.secondaryColor,
            subtitle: 'Revenue generado',
            trend: '+18%',
            isPositiveTrend: true,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: KpiCard(
            title: 'Asistentes',
            value: totalAttendees.toString(),
            icon: Icons.people_rounded,
            iconColor: theme.tertiaryColor,
            subtitle: 'Registros confirmados',
            trend: '+8%',
            isPositiveTrend: true,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: KpiCard(
            title: 'Check-in Rate',
            value: '${checkInRate.toStringAsFixed(1)}%',
            icon: Icons.check_circle_rounded,
            iconColor: theme.success,
            subtitle: 'Asistencia actual',
            trend: checkInRate >= 70 ? '+5%' : '-2%',
            isPositiveTrend: checkInRate >= 70,
          ),
        ),
      ],
    );
  }

  Widget _buildSalesChart(AppTheme theme) {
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
              Text(
                'Ventas de Tickets - Últimos 7 Días',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: theme.primaryText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            child: SfCartesianChart(
              plotAreaBorderWidth: 0,
              primaryXAxis: CategoryAxis(
                majorGridLines: const MajorGridLines(width: 0),
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
              ),
              primaryYAxis: NumericAxis(
                axisLine: const AxisLine(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                labelStyle: GoogleFonts.poppins(
                  fontSize: 11,
                  color: theme.secondaryText,
                ),
              ),
              series: <CartesianSeries>[
                LineSeries<DailySales, String>(
                  dataSource: mockDailySales,
                  xValueMapper: (DailySales sales, _) =>
                      DateFormat('dd/MM').format(sales.date),
                  yValueMapper: (DailySales sales, _) => sales.ticketsSold,
                  name: 'Tickets',
                  color: theme.primaryColor,
                  width: 3,
                  markerSettings: MarkerSettings(
                    isVisible: true,
                    color: theme.primaryColor,
                    borderColor: theme.secondaryBackground,
                    borderWidth: 2,
                  ),
                ),
              ],
              tooltipBehavior: TooltipBehavior(
                enable: true,
                textStyle: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketDistributionChart(
    AppTheme theme,
    TicketProvider ticketProvider,
  ) {
    final generalCount =
        ticketProvider.getTicketsByType(TicketType.general).length;
    final vipCount = ticketProvider.getTicketsByType(TicketType.vip).length;
    final studentCount =
        ticketProvider.getTicketsByType(TicketType.student).length;

    final chartData = [
      TicketTypeDistribution(
        type: 'General',
        count: generalCount,
        revenue: 0.0,
        color: theme.tertiaryColor,
      ),
      TicketTypeDistribution(
        type: 'VIP',
        count: vipCount,
        revenue: 0.0,
        color: theme.primaryColor,
      ),
      TicketTypeDistribution(
        type: 'Estudiante',
        count: studentCount,
        revenue: 0.0,
        color: theme.secondaryColor,
      ),
    ];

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
                  'Distribución por Tipo',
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
                  fontSize: 12,
                  color: theme.primaryText,
                ),
                overflowMode: LegendItemOverflowMode.wrap,
              ),
              series: <CircularSeries>[
                DoughnutSeries<TicketTypeDistribution, String>(
                  dataSource: chartData,
                  xValueMapper: (TicketTypeDistribution data, _) => data.type,
                  yValueMapper: (TicketTypeDistribution data, _) => data.count,
                  pointColorMapper: (TicketTypeDistribution data, _) =>
                      data.color,
                  dataLabelSettings: DataLabelSettings(
                    isVisible: true,
                    labelPosition: ChartDataLabelPosition.outside,
                    textStyle: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                  ),
                  dataLabelMapper: (TicketTypeDistribution data, _) =>
                      '${data.count.toInt()}',
                ),
              ],
              tooltipBehavior: TooltipBehavior(
                enable: true,
                textStyle: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingSessions(
      AppTheme theme, SessionProvider sessionProvider) {
    final upcomingSessions = sessionProvider.sessions
        .where((s) => s.startTime.isAfter(DateTime.now()))
        .toList()
      ..sort((a, b) => a.startTime.compareTo(b.startTime));

    final sessionsToShow = upcomingSessions.take(5).toList();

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
                Icons.event_rounded,
                color: theme.alternate,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Próximas Sesiones',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (sessionsToShow.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'No hay sesiones programadas',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: theme.secondaryText,
                  ),
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sessionsToShow.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final session = sessionsToShow[index];
                return _buildSessionItem(theme, session);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildSessionItem(AppTheme theme, Session session) {
    Color typeColor;
    switch (session.type) {
      case SessionType.keynote:
        typeColor = theme.primaryColor;
        break;
      case SessionType.workshop:
        typeColor = theme.secondaryColor;
        break;
      case SessionType.panel:
        typeColor = theme.tertiaryColor;
        break;
      case SessionType.networking:
        typeColor = theme.alternate;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.primaryBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: typeColor.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 50,
            decoration: BoxDecoration(
              color: typeColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.primaryText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: 14,
                      color: theme.secondaryText,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        formatDateTimeFull(session.startTime),
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: theme.secondaryText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.meeting_room_rounded,
                      size: 14,
                      color: theme.secondaryText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      session.room,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: theme.secondaryText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentRegistrations(
      AppTheme theme, AttendeeProvider attendeeProvider) {
    final recentAttendees = attendeeProvider.attendees.toList()
      ..sort((a, b) => b.registrationDate.compareTo(a.registrationDate));

    final attendeesToShow = recentAttendees.take(5).toList();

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
                Icons.person_add_rounded,
                color: theme.success,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Registros Recientes',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (attendeesToShow.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'No hay registros aún',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: theme.secondaryText,
                  ),
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: attendeesToShow.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final attendee = attendeesToShow[index];
                return _buildAttendeeItem(theme, attendee);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildAttendeeItem(AppTheme theme, Attendee attendee) {
    return Container(
      padding: const EdgeInsets.all(12),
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
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.primaryColor,
                  theme.secondaryColor,
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                attendee.name.substring(0, 1).toUpperCase(),
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attendee.name,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.primaryText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  attendee.email,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: theme.secondaryText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: attendee.checkedIn
                  ? theme.success.withOpacity(0.1)
                  : theme.tertiaryBackground,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              attendee.checkedIn
                  ? Icons.check_circle_rounded
                  : Icons.pending_rounded,
              size: 16,
              color: attendee.checkedIn ? theme.success : theme.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
