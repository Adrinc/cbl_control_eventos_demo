/// TechSummit 2026 - Event Management Demo Mock Data
/// All data is hardcoded and lives only in memory during the session
/// NO backend connections, NO authentication, NO persistence
library;

import 'package:flutter/material.dart';
import 'package:control_eventos_demo/models/models.dart';

/// ============================================================================
/// TICKETS DATA
/// ============================================================================

final List<Ticket> mockTickets = [
  // VIP Tickets (20)
  Ticket(
    id: 'TKT-VIP-001',
    attendeeName: 'Carlos Méndez Rivera',
    attendeeEmail: 'carlos.mendez@techcorp.mx',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 1, 10, 30),
    company: 'TechCorp México',
  ),
  Ticket(
    id: 'TKT-VIP-002',
    attendeeName: 'María Fernanda López',
    attendeeEmail: 'mf.lopez@innovatech.com',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 2, 14, 15),
    company: 'InnovaTech Solutions',
  ),
  Ticket(
    id: 'TKT-VIP-003',
    attendeeName: 'Roberto Sánchez Vargas',
    attendeeEmail: 'r.sanchez@digitalwave.io',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 3, 9, 45),
    company: 'Digital Wave',
  ),
  Ticket(
    id: 'TKT-VIP-004',
    attendeeName: 'Ana Gabriela Torres',
    attendeeEmail: 'ana.torres@cloudmx.com',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 3, 16, 20),
    company: 'CloudMX',
  ),
  Ticket(
    id: 'TKT-VIP-005',
    attendeeName: 'Luis Alberto Ramírez',
    attendeeEmail: 'l.ramirez@softwaredev.mx',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 4, 11, 0),
    company: 'Software Dev MX',
  ),
  Ticket(
    id: 'TKT-VIP-006',
    attendeeName: 'Patricia Herrera González',
    attendeeEmail: 'patricia.herrera@datatech.com',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.pending,
    purchaseDate: DateTime(2026, 2, 5, 13, 30),
    company: 'DataTech Consulting',
  ),
  Ticket(
    id: 'TKT-VIP-007',
    attendeeName: 'Jorge Alberto Domínguez',
    attendeeEmail: 'jorge.dominguez@ailab.mx',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 6, 10, 15),
    company: 'AI Lab México',
  ),
  Ticket(
    id: 'TKT-VIP-008',
    attendeeName: 'Gabriela Morales Cruz',
    attendeeEmail: 'gaby.morales@cyberprotect.com',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 6, 15, 45),
    company: 'Cyber Protect',
  ),
  Ticket(
    id: 'TKT-VIP-009',
    attendeeName: 'Fernando Castillo Ruiz',
    attendeeEmail: 'f.castillo@blockchain.mx',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 7, 12, 0),
    company: 'Blockchain México',
  ),
  Ticket(
    id: 'TKT-VIP-010',
    attendeeName: 'Daniela Rojas Martínez',
    attendeeEmail: 'daniela.rojas@iotworld.com',
    type: TicketType.vip,
    price: TicketType.vip.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 8, 9, 30),
    company: 'IoT World',
  ),
  // General Tickets (50)
  Ticket(
    id: 'TKT-GEN-001',
    attendeeName: 'Miguel Ángel Reyes',
    attendeeEmail: 'miguel.reyes@gmail.com',
    type: TicketType.general,
    price: TicketType.general.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 1, 28, 14, 20),
  ),
  Ticket(
    id: 'TKT-GEN-002',
    attendeeName: 'Laura Patricia Soto',
    attendeeEmail: 'laura.soto@outlook.com',
    type: TicketType.general,
    price: TicketType.general.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 1, 29, 10, 45),
  ),
  Ticket(
    id: 'TKT-GEN-003',
    attendeeName: 'Andrés Felipe Núñez',
    attendeeEmail: 'andres.nunez@yahoo.com',
    type: TicketType.general,
    price: TicketType.general.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 1, 30, 16, 15),
  ),
  Ticket(
    id: 'TKT-GEN-004',
    attendeeName: 'Sofía Alejandra Campos',
    attendeeEmail: 'sofia.campos@hotmail.com',
    type: TicketType.general,
    price: TicketType.general.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 1, 31, 11, 30),
    company: 'Freelance',
  ),
  Ticket(
    id: 'TKT-GEN-005',
    attendeeName: 'Ricardo Javier Mendoza',
    attendeeEmail: 'ricardo.mendoza@protonmail.com',
    type: TicketType.general,
    price: TicketType.general.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 1, 13, 0),
    company: 'StartUp Innovation',
  ),
  // Student Tickets (30)
  Ticket(
    id: 'TKT-STU-001',
    attendeeName: 'Diego Martínez López',
    attendeeEmail: 'diego.martinez@unam.mx',
    type: TicketType.student,
    price: TicketType.student.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 5, 9, 0),
    company: 'UNAM',
  ),
  Ticket(
    id: 'TKT-STU-002',
    attendeeName: 'Valeria Gutiérrez Pérez',
    attendeeEmail: 'valeria.gutierrez@itesm.mx',
    type: TicketType.student,
    price: TicketType.student.price,
    status: TicketStatus.paid,
    purchaseDate: DateTime(2026, 2, 5, 10, 30),
    company: 'ITESM',
  ),
  Ticket(
    id: 'TKT-STU-003',
    attendeeName: 'Eduardo Hernández Silva',
    attendeeEmail: 'eduardo.hernandez@ipn.mx',
    type: TicketType.student,
    price: TicketType.student.price,
    status: TicketStatus.pending,
    purchaseDate: DateTime(2026, 2, 6, 14, 45),
    company: 'IPN',
  ),
];

/// ============================================================================
/// ATTENDEES DATA
/// ============================================================================

final List<Attendee> mockAttendees = [
  Attendee(
    id: 'ATT-001',
    name: 'Carlos Méndez Rivera',
    email: 'carlos.mendez@techcorp.mx',
    company: 'TechCorp México',
    jobTitle: 'CTO',
    phone: '+52 55 1234 5678',
    ticketType: 'VIP',
    checkedIn: true,
    registrationDate: DateTime(2026, 2, 1, 10, 30),
    checkInTime: DateTime(2026, 5, 15, 8, 45),
  ),
  Attendee(
    id: 'ATT-002',
    name: 'María Fernanda López',
    email: 'mf.lopez@innovatech.com',
    company: 'InnovaTech Solutions',
    jobTitle: 'CEO',
    phone: '+52 55 2345 6789',
    ticketType: 'VIP',
    checkedIn: true,
    registrationDate: DateTime(2026, 2, 2, 14, 15),
    checkInTime: DateTime(2026, 5, 15, 8, 30),
  ),
  Attendee(
    id: 'ATT-003',
    name: 'Roberto Sánchez Vargas',
    email: 'r.sanchez@digitalwave.io',
    company: 'Digital Wave',
    jobTitle: 'Director de Innovación',
    phone: '+52 55 3456 7890',
    ticketType: 'VIP',
    checkedIn: false,
    registrationDate: DateTime(2026, 2, 3, 9, 45),
  ),
  Attendee(
    id: 'ATT-004',
    name: 'Miguel Ángel Reyes',
    email: 'miguel.reyes@gmail.com',
    jobTitle: 'Desarrollador Full Stack',
    phone: '+52 55 4567 8901',
    ticketType: 'General',
    checkedIn: true,
    registrationDate: DateTime(2026, 1, 28, 14, 20),
    checkInTime: DateTime(2026, 5, 15, 9, 15),
  ),
  Attendee(
    id: 'ATT-005',
    name: 'Diego Martínez López',
    email: 'diego.martinez@unam.mx',
    company: 'UNAM',
    jobTitle: 'Estudiante de Ingeniería',
    phone: '+52 55 5678 9012',
    ticketType: 'Estudiante',
    checkedIn: false,
    registrationDate: DateTime(2026, 2, 5, 9, 0),
  ),
];

/// ============================================================================
/// SESSIONS DATA
/// ============================================================================

final List<Session> mockSessions = [
  // Day 1 - May 15, 2026
  Session(
    id: 'SES-001',
    title: 'El Futuro de la Inteligencia Artificial en Latinoamérica',
    speaker: 'Dr. Ana Gabriela Torres',
    speakerTitle: 'PhD en IA',
    speakerCompany: 'CloudMX',
    type: SessionType.keynote,
    room: 'Auditorio Principal',
    startTime: DateTime(2026, 5, 15, 9, 0),
    endTime: DateTime(2026, 5, 15, 10, 30),
    capacity: 500,
    enrolled: 487,
    description:
        'Una visión integral sobre el impacto de la IA en el desarrollo tecnológico de la región.',
    tags: ['IA', 'Machine Learning', 'Innovación'],
  ),
  Session(
    id: 'SES-002',
    title: 'Desarrollo de Aplicaciones Cloud Native con Kubernetes',
    speaker: 'Ing. Roberto Sánchez Vargas',
    speakerTitle: 'Director de Innovación',
    speakerCompany: 'Digital Wave',
    type: SessionType.workshop,
    room: 'Sala A',
    startTime: DateTime(2026, 5, 15, 11, 0),
    endTime: DateTime(2026, 5, 15, 13, 0),
    capacity: 80,
    enrolled: 76,
    description:
        'Workshop práctico sobre arquitectura cloud native y orquestación de contenedores.',
    tags: ['Kubernetes', 'DevOps', 'Cloud'],
  ),
  Session(
    id: 'SES-003',
    title: 'Ciberseguridad: Protegiendo tu Infraestructura Digital',
    speaker: 'Gabriela Morales Cruz',
    speakerTitle: 'Security Expert',
    speakerCompany: 'Cyber Protect',
    type: SessionType.workshop,
    room: 'Sala B',
    startTime: DateTime(2026, 5, 15, 11, 0),
    endTime: DateTime(2026, 5, 15, 13, 0),
    capacity: 60,
    enrolled: 58,
    description:
        'Estrategias y herramientas para proteger tus sistemas contra amenazas modernas.',
    tags: ['Seguridad', 'Hacking Ético', 'Infraestructura'],
  ),
  Session(
    id: 'SES-004',
    title: 'Panel: El Estado del Desarrollo de Software en México',
    speaker: 'Luis Alberto Ramírez',
    speakerTitle: 'CEO',
    speakerCompany: 'Software Dev MX',
    type: SessionType.panel,
    room: 'Auditorio Principal',
    startTime: DateTime(2026, 5, 15, 14, 0),
    endTime: DateTime(2026, 5, 15, 15, 30),
    capacity: 500,
    enrolled: 423,
    description:
        'Líderes de la industria discuten el presente y futuro del desarrollo de software en México.',
    tags: ['Desarrollo', 'Industria', 'Tendencias'],
  ),
  Session(
    id: 'SES-005',
    title: 'Networking Coffee Break',
    speaker: 'Evento Social',
    type: SessionType.networking,
    room: 'Terraza Principal',
    startTime: DateTime(2026, 5, 15, 15, 30),
    endTime: DateTime(2026, 5, 15, 16, 30),
    capacity: 600,
    enrolled: 512,
    description: 'Espacio de networking informal con café y bocadillos.',
    tags: ['Networking', 'Social'],
  ),
  // Day 2 - May 16, 2026
  Session(
    id: 'SES-006',
    title: 'Blockchain y el Futuro de las Transacciones Digitales',
    speaker: 'Fernando Castillo Ruiz',
    speakerTitle: 'Blockchain Expert',
    speakerCompany: 'Blockchain México',
    type: SessionType.keynote,
    room: 'Auditorio Principal',
    startTime: DateTime(2026, 5, 16, 9, 0),
    endTime: DateTime(2026, 5, 16, 10, 30),
    capacity: 500,
    enrolled: 445,
    description:
        'Explorando las aplicaciones prácticas de blockchain más allá de las criptomonedas.',
    tags: ['Blockchain', 'Criptomonedas', 'FinTech'],
  ),
  Session(
    id: 'SES-007',
    title: 'IoT: Conectando el Mundo Físico y Digital',
    speaker: 'Daniela Rojas Martínez',
    speakerTitle: 'IoT Architect',
    speakerCompany: 'IoT World',
    type: SessionType.workshop,
    room: 'Sala A',
    startTime: DateTime(2026, 5, 16, 11, 0),
    endTime: DateTime(2026, 5, 16, 13, 0),
    capacity: 70,
    enrolled: 65,
    description:
        'Diseño e implementación de soluciones IoT escalables y seguras.',
    tags: ['IoT', 'Sensores', 'Edge Computing'],
  ),
];

/// ============================================================================
/// SALES STATISTICS (for Dashboard KPIs and Charts)
/// ============================================================================

class TicketSalesStats {
  final int totalTicketsSold;
  final double totalRevenue;
  final int registeredAttendees;
  final double occupancyRate;
  final int checkedInAttendees;

  TicketSalesStats({
    required this.totalTicketsSold,
    required this.totalRevenue,
    required this.registeredAttendees,
    required this.occupancyRate,
    required this.checkedInAttendees,
  });
}

// Calculate stats from mockTickets
final ticketSalesStats = TicketSalesStats(
  totalTicketsSold:
      mockTickets.where((t) => t.status == TicketStatus.paid).length,
  totalRevenue: mockTickets
      .where((t) => t.status == TicketStatus.paid)
      .fold(0.0, (sum, ticket) => sum + ticket.price),
  registeredAttendees: mockAttendees.length,
  occupancyRate: 78.5, // Simulated event capacity percentage
  checkedInAttendees: mockAttendees.where((a) => a.checkedIn).length,
);

// Daily sales data for charts
class DailySales {
  final DateTime date;
  final int ticketsSold;
  final double revenue;

  DailySales({
    required this.date,
    required this.ticketsSold,
    required this.revenue,
  });
}

final List<DailySales> mockDailySales = [
  DailySales(
    date: DateTime(2026, 1, 28),
    ticketsSold: 15,
    revenue: 35700.0,
  ),
  DailySales(
    date: DateTime(2026, 1, 29),
    ticketsSold: 22,
    revenue: 52800.0,
  ),
  DailySales(
    date: DateTime(2026, 1, 30),
    ticketsSold: 18,
    revenue: 43200.0,
  ),
  DailySales(
    date: DateTime(2026, 1, 31),
    ticketsSold: 12,
    revenue: 28800.0,
  ),
  DailySales(
    date: DateTime(2026, 2, 1),
    ticketsSold: 25,
    revenue: 71500.0,
  ),
  DailySales(
    date: DateTime(2026, 2, 2),
    ticketsSold: 20,
    revenue: 48000.0,
  ),
  DailySales(
    date: DateTime(2026, 2, 3),
    ticketsSold: 16,
    revenue: 38400.0,
  ),
];

// Ticket type distribution for pie chart
class TicketTypeDistribution {
  final String type;
  final int count;
  final double revenue;
  final Color? color;

  TicketTypeDistribution({
    required this.type,
    required this.count,
    required this.revenue,
    this.color,
  });
}

final List<TicketTypeDistribution> mockTicketTypeDistribution = [
  TicketTypeDistribution(
    type: 'General',
    count: mockTickets
        .where((t) =>
            t.type == TicketType.general && t.status == TicketStatus.paid)
        .length,
    revenue: mockTickets
        .where((t) =>
            t.type == TicketType.general && t.status == TicketStatus.paid)
        .fold(0.0, (sum, t) => sum + t.price),
  ),
  TicketTypeDistribution(
    type: 'VIP',
    count: mockTickets
        .where((t) => t.type == TicketType.vip && t.status == TicketStatus.paid)
        .length,
    revenue: mockTickets
        .where((t) => t.type == TicketType.vip && t.status == TicketStatus.paid)
        .fold(0.0, (sum, t) => sum + t.price),
  ),
  TicketTypeDistribution(
    type: 'Estudiante',
    count: mockTickets
        .where((t) =>
            t.type == TicketType.student && t.status == TicketStatus.paid)
        .length,
    revenue: mockTickets
        .where((t) =>
            t.type == TicketType.student && t.status == TicketStatus.paid)
        .fold(0.0, (sum, t) => sum + t.price),
  ),
];
