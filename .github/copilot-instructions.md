# Copilot Instructions for TechSummit 2026 - Event Management Demo

## Project Overview
**TechSummit 2026 Event Control Demo** is a cross-platform Flutter demo application (Web, Windows, iOS, Android, macOS, Linux) showcasing a professional event management system for conferences and ticketing. Built with Provider state management, responsive design, PlutoGrid tables (desktop), Syncfusion charts, and elegant UI components. **This is a pure demo application with hardcoded data - NO backend connections, NO authentication, NO data persistence.**

**Purpose**: Demonstrate CBLuna's capabilities in creating sophisticated event management dashboards with ticket sales, attendee registration, session scheduling, and real-time statistics for corporate conferences.

## Architecture Patterns

### Page Structure & Modularity
- **Page Organization**: Each page has its own folder under `lib/pages/`
- **Page-Specific Widgets**: Each page folder contains its own `widgets/` subfolder for modular components
  - Example: `lib/pages/tickets/widgets/ticket_form.dart`, `lib/pages/dashboard/widgets/sales_chart.dart`
  - This keeps pages under 700 lines by extracting complex components
- **Global Widgets**: Shared components (Sidebar, Header, Navbar) live in `lib/widgets/`
- **Folder Structure**:
  - `lib/pages/dashboard/` → `dashboard_page.dart` + `widgets/` subfolder
  - `lib/pages/tickets/` → `tickets_page.dart` + `widgets/` subfolder
  - `lib/widgets/` → Sidebar, Header, Navbar (used across all pages)
- **Navigation**: No transition animations when switching pages via sidebar (use `NoTransitionPage` or `pageBuilder` with zero duration)

### State Management
- **Provider Pattern**: Uses `provider: ^6.1.1` for dependency injection and state management
- **Key Providers** (in `lib/providers/`):
  - `NavigationProvider()`: Handles navigation between pages (Dashboard, Tickets, Attendees, Agenda, Reports)
  - `ThemeProvider()`: Manages light/dark mode toggle
  - `TicketProvider()`: Manages ticket CRUD operations (in-memory)
  - `AttendeeProvider()`: Manages attendee registration and check-in status
  - `SessionProvider()`: Manages event sessions/agenda
  - Demo-specific providers for temporary UI state only
- **Setup**: Providers are registered in `main()` via `MultiProvider` before app initialization
- Reference: [lib/main.dart](lib/main.dart)

### Routing
- **Router**: `go_router: ^14.8.1` for declarative navigation
- **Key Config**: Single router file at [lib/router/router.dart](lib/router/router.dart)
- **URL Strategy**: Uses `url_strategy: ^0.2.0` to remove `#` from web URLs (configured in `main()`)
- **No Authentication**: Direct access to all pages - no login required
- **No Transition Animations**: Use `NoTransitionPage` or custom `pageBuilder` with `Duration.zero` for instant page switching
- Routes:
  - `/` → Dashboard (landing page with KPIs and charts)
  - `/tickets` → Ticket management (PlutoGrid on desktop, Cards on mobile)
  - `/attendees` → Attendee registration and check-in
  - `/agenda` → Event sessions and schedule
  - `/reports` → Statistics and advanced charts
  - `/settings` → Event configuration (optional)
  - External redirect: Exit button opens `https://cbluna.com/` in same window

### Theme System
- **Corporate Professional Theme**: Single consistent color palette throughout the app
- **Color Palette**:
  - **Light Mode**:
    - Primary: `#1E3A8A` (Deep corporate blue)
    - Secondary: `#7C3AED` (Tech purple)
    - Accent: `#F59E0B` (Amber for CTAs)
    - Success: `#10B981` (Emerald green)
    - Warning: `#F59E0B` (Amber)
    - Error: `#EF4444` (Coral red)
    - Background: `#F9FAFB` (Light gray)
    - Surface: `#FFFFFF` (White)
    - Text Primary: `#111827` (Dark gray)
    - Text Secondary: `#6B7280` (Medium gray)
  - **Dark Mode**:
    - Primary: `#3B82F6` (Bright blue)
    - Secondary: `#A78BFA` (Light purple)
    - Accent: `#FBBF24` (Bright amber)
    - Background: `#0F172A` (Deep dark blue)
    - Surface: `#1E293B` (Slate)
    - Text Primary: `#F1F5F9` (Off-white)
    - Text Secondary: `#94A3B8` (Light gray)
- **Toggle**: Manual light/dark mode toggle in sidebar/header
- **Storage**: Theme preference saved via `SharedPreferences` under key `__theme_mode__`
- **Font**: Uses `google_fonts: ^6.2.1` with Poppins as primary font
- **Design Elements**: Rounded borders (8-12px), elevation/shadows for depth, bold text for emphasis

### Data Layer (Mock/Hardcoded)
- **Mock Data**: All data in [lib/data/mock_data.dart](lib/data/mock_data.dart)
  - **Tickets**: 50-100 sample tickets (General, VIP, Student types)
  - **Attendees**: 80-150 registered attendees with check-in status
  - **Sessions**: 15-25 conference sessions (Keynotes, Workshops, Panels)
  - **Sales Data**: Daily ticket sales trends, revenue by type
  - **Event Info**: TechSummit 2026 details (dates, venue, capacity)
- **Temporal Persistence**: Users can create/edit/delete records during session
- **No Real Persistence**: All changes lost on page refresh/app restart
- **No Backend**: Zero API calls, zero database queries, pure in-memory operations
- **Models**: Simplified models in [lib/models/](lib/models/) (Ticket, Attendee, Session, etc.)

## Project Structure

```
lib/
├── main.dart              # App entry, MultiProvider setup
├── data/                  # Mock/hardcoded data
│   ├── mock_data.dart     # Central data hub (tickets, attendees, sessions)
│   ├── tickets_data.dart  # Ticket records with types and pricing
│   ├── attendees_data.dart # Attendee registrations and check-ins
│   └── sessions_data.dart  # Event agenda and sessions
├── functions/             # Pure utility functions
│   ├── date_format.dart   # "16 de enero del 2026 a las 17:30" formatting
│   ├── money_format.dart  # Currency formatting for ticket prices
│   └── form_textfield_width.dart, phone_format.dart, etc.
├── helpers/               # Shared utilities and constants
│   ├── constants.dart     # Breakpoints (mobileSize = 768), colors, page routes
│   ├── globals.dart       # Global keys (navigation, snackbar)
│   └── color_extension.dart, scroll_behavior.dart
├── internationalization/  # i18n with intl package (Spanish support)
├── models/                # Simplified Dart models
│   ├── ticket.dart        # Ticket model (id, attendee, type, price, status)
│   ├── attendee.dart      # Attendee model (name, email, company, checkIn)
│   ├── session.dart       # Session model (title, speaker, room, time, capacity)
│   └── models.dart        # Barrel file
├── pages/                 # Full-page widgets
│   ├── main_container/    # Main layout with sidebar/navbar + header
│   │   └── main_container_page.dart
│   ├── dashboard/         # Dashboard page (KPIs, charts, stats)
│   │   ├── dashboard_page.dart
│   │   └── widgets/       # Dashboard-specific widgets
│   │       ├── sales_chart_widget.dart
│   │       ├── kpi_section.dart
│   │       └── upcoming_sessions_widget.dart
│   ├── tickets/           # Ticket management (PlutoGrid/Cards)
│   │   ├── tickets_page.dart
│   │   └── widgets/       # Tickets-specific widgets
│   │       ├── ticket_form.dart
│   │       ├── ticket_pluto_grid.dart
│   │       └── ticket_mobile_list.dart
│   ├── attendees/         # Attendee registration (PlutoGrid/Cards)
│   │   ├── attendees_page.dart
│   │   └── widgets/       # Attendees-specific widgets
│   │       ├── attendee_form.dart
│   │       └── check_in_toggle.dart
│   ├── agenda/            # Event sessions schedule (PlutoGrid/Cards)
│   │   ├── agenda_page.dart
│   │   └── widgets/       # Agenda-specific widgets
│   │       └── session_form.dart
│   ├── reports/           # Advanced statistics (Syncfusion charts)
│   │   ├── reports_page.dart
│   │   └── widgets/       # Reports-specific widgets
│   │       └── chart_filters.dart
│   ├── settings/          # Event configuration (optional)
│   │   ├── settings_page.dart
│   │   └── widgets/
│   └── page_not_found/    # 404 fallback
│       └── page_not_found.dart
├── providers/             # ChangeNotifier providers
│   ├── navigation_provider.dart  # Page navigation state
│   ├── theme_provider.dart       # Light/dark mode toggle
│   ├── ticket_provider.dart      # Ticket CRUD operations
│   ├── attendee_provider.dart    # Attendee management
│   └── session_provider.dart     # Session/agenda management
├── router/                # GoRouter configuration
│   └── router.dart        # All route definitions (NO transition animations)
├── theme/                 # Theme definitions
│   └── theme.dart         # Main theme file with color palette (light/dark)
└── widgets/               # Global reusable UI components (used across pages)
    ├── sidebar/           # Desktop sidebar (collapsible)
    │   ├── sidebar.dart
    │   └── sidebar_item.dart
    ├── navbar/            # Mobile navbar (hamburger menu)
    │   └── mobile_navbar.dart
    ├── header/            # Global header with page title
    │   └── page_header.dart
    ├── kpi_card.dart      # Dashboard KPI cards
    ├── ticket_card.dart   # Mobile ticket card
    ├── attendee_card.dart # Mobile attendee card
    ├── session_card.dart  # Mobile session card
    └── charts/            # Syncfusion chart wrappers
        ├── line_chart.dart
        ├── pie_chart.dart
        └── bar_chart.dart
```

## Critical Dependencies & Integration Points

### UI Libraries
- **pluto_grid**: Data tables for desktop (with column expansion + pagination enabled by default)
- **syncfusion_flutter_charts**: Professional charts for dashboard and reports (line, pie, bar, donut)
- **google_fonts**: Typography via Poppins font
- **provider**: State management
- **go_router**: Navigation and routing
- **shared_preferences**: Theme mode persistence only
- **url_launcher**: For opening https://cbluna.com/ in same window

### Demo-Specific
- **No external services**: All third-party services removed
- **No authentication**: Direct access to all pages
- **Temporal persistence**: CRUD operations work in-memory during session
- **Responsive Design**:
  - Desktop (>768px): PlutoGrid tables, collapsible sidebar
  - Mobile (≤768px): Card layouts, hamburger navbar
- **PlutoGrid Defaults**: Column expansion + pagination enabled
- **Date Format**: "16 de enero del 2026 a las 17:30" (Spanish locale)
- **Exit Button**: Redirects to https://cbluna.com/ in same window
- **Professional Design**: Rounded borders (8-12px), elevation shadows, bold emphasis, icons in tables

## Important Conventions

### Naming & Organization
- **Files**: `snake_case.dart` for files, camelCase for classes/variables
- **Imports**: Group as (1) dart:, (2) package:flutter, (3) package:third_party, (4) relative imports
- **Constants**: All caps with underscores (e.g., `kThemeModeKey`, `organizationId`)

### State Updates
- **Never mutate**: Always create new instances or use `notifyListeners()` in ChangeNotifiers
- **Build context usage**: Pass context when needed for theme/localization, avoid storing globally
- **Disposal**: Remember to dispose listeners/controllers in `dispose()` methods

### Error Handling
- **No network errors**: No API calls to fail
- **UI feedback**: Use `snackbarKey` (GlobalKey in globals.dart) for user messages
- **Validation**: Client-side only (email format, required fields)

## Build & Deployment

### Commands
```bash
# Clean & prepare
flutter clean && flutter pub get

# Windows debug/release
flutter run -d windows
flutter build windows --release

# Web deployment
flutter build web --release
# Output: build/web/ (serve with static hosting)

# Mobile builds
flutter build apk --release      # Android
flutter build ios --release      # iOS
```

### Important Notes
- **Windows symlink issue**: If you get `ephemeral\.plugin_symlinks` errors, run `flutter clean`
- **Web**: Check `build/web/index.html` for configuration after build
- **Intl override**: Project requires `intl: ^0.19.0` due to pluto_grid and syncfusion compatibility
- **PlutoGrid License**: May show evaluation banner (acceptable for demo purposes)

## Common Workflows

### Adding a New Page
1. Create page folder in `lib/pages/my_page/` with `my_page.dart` + `widgets/` subfolder
2. Add route to [lib/router/router.dart](lib/router/router.dart) with `NoTransitionPage` or zero-duration pageBuilder
3. Create provider in `lib/providers/` if managing state (e.g., `MyPageProvider`)
4. Register provider in `main()` `MultiProvider` list
5. Add navigation item to sidebar/navbar widgets
6. Extract complex UI into page-specific widgets (keep page under 700 lines)

### Creating Page-Specific Widgets
1. Create widget file in `lib/pages/[page_name]/widgets/my_widget.dart`
2. Import and use in parent page (`[page_name]_page.dart`)
3. Pass required data via constructor parameters
4. Example: `lib/pages/tickets/widgets/ticket_form.dart` used only in `tickets_page.dart`

### Creating Global Widgets
1. Create widget file in `lib/widgets/my_global_widget.dart` (or subfolder like `lib/widgets/sidebar/`)
2. Import in multiple pages as needed
3. Example: Sidebar, Header, Navbar, reusable Card components

### Adding Mock Data
1. Define model in `lib/models/` (e.g., `Ticket`, `Attendee`, `Session`)
2. Add sample data to [lib/data/mock_data.dart](lib/data/mock_data.dart) as static lists
3. Import and use directly in providers for CRUD operations
4. Remember: Changes persist only in memory during session

### Creating a PlutoGrid Table (Desktop)
1. Import `pluto_grid` package
2. Define `PlutoColumn` list with field names, types, and renderers
3. Convert model data to `PlutoRow` list
4. Instantiate `PlutoGrid` with:
   - `columns`: Column definitions
   - `rows`: Row data
   - `configuration`: Set `columnSizeConfig` (auto-resize) and pagination
5. Add action buttons using cell renderers for edit/delete

### Creating Card Layout (Mobile)
1. Create custom Card widget in `lib/widgets/` (e.g., `ticket_card.dart`)
2. Use `Card` with `elevation`, rounded `BorderRadius`, padding
3. Display model fields with icons, bold labels, status badges
4. Add action buttons (IconButton) for edit/delete
5. Wrap in `ListView.builder` for scrollable list

### Styling Pages
- Use `AppTheme.of(context)` to get current theme colors/styles
- Reference [lib/theme/theme.dart](lib/theme/theme.dart) for available color properties
- Responsive breakpoint: `mobileSize = 768` pixels (check in [lib/helpers/constants.dart](lib/helpers/constants.dart))

## What You MUST Know Before Coding

1. **No backend**: This is a pure demo - no APIs, no database, no real persistence
2. **Temporal CRUD**: Users can create/edit/delete records, but changes lost on refresh
3. **Mock data only**: All data in [lib/data/mock_data.dart](lib/data/mock_data.dart) - operations in-memory
4. **No authentication**: Direct access to all pages - no login page
5. **PlutoGrid**: Desktop tables with column expansion + pagination enabled by default
6. **Syncfusion Charts**: Primary charting library for dashboard graphs (line, pie, bar)
7. **Responsive**: Desktop uses PlutoGrid + sidebar; Mobile uses Cards + hamburger navbar
8. **Professional Design**: Rounded corners, shadows, bold text, icons, elegant color palette
9. **Date Formatting**: Use "16 de enero del 2026 a las 17:30" format (Spanish)
10. **Exit Button**: Opens https://cbluna.com/ in same window (url_launcher)
11. **Theme Toggle**: Manual light/dark mode switch in UI (not automatic per dashboard)

## Quick Links
- **Demo Purpose**: Showcase CBLuna's event management and ticketing system capabilities
- **Event Context**: TechSummit 2026 - Corporate technology conference
- **Design System**: Professional blue/purple palette with amber accents
- **Key Features**: Ticket sales, attendee registration, session scheduling, real-time analytics
- **Target Audience**: Potential clients evaluating event management solutions
- **Main Site**: https://cbluna.com/ (exit button destination)

## Pages Overview

### 1. Dashboard (Landing Page)
- **Purpose**: Overview of event statistics and KPIs
- **Components**:
  - 4 KPI Cards: Total tickets sold, revenue, registered attendees, occupancy rate
  - Line chart: Daily ticket sales trend (Syncfusion)
  - Pie chart: Ticket types distribution (General, VIP, Student)
  - Upcoming sessions widget
  - Recent registrations list

### 2. Tickets Management
- **Purpose**: CRUD operations for event tickets
- **Desktop**: PlutoGrid with columns (ID, Attendee, Type, Price, Status, Purchase Date, Actions)
- **Mobile**: Card layout with ticket details
- **Features**: Create new ticket, edit, delete, filter by type/status, search
- **Status Colors**: Paid (green), Pending (amber), Cancelled (red)

### 3. Attendees Registration
- **Purpose**: Manage attendee records and check-in status
- **Desktop**: PlutoGrid with columns (Name, Email, Company, Ticket Type, Check-in, Registration Date)
- **Mobile**: Card layout with attendee info
- **Features**: Register new attendee, update info, check-in toggle, search/filter
- **Check-in Badge**: Visual indicator (checkmark icon + color)

### 4. Event Agenda/Sessions
- **Purpose**: Conference schedule management
- **Desktop**: PlutoGrid with columns (Session Title, Speaker, Room, Time, Capacity, Enrolled, Status)
- **Mobile**: Card layout with session details
- **Features**: Add session, edit details, color-code by type (Keynote, Workshop, Panel)
- **Time Format**: "16 de enero del 2026 a las 17:30"

### 5. Reports & Statistics
- **Purpose**: Advanced analytics and data visualization
- **Charts** (Syncfusion):
  - Sales by ticket type over time (Line/Area)
  - Room occupancy rates (Bar)
  - Registration timeline (Line)
  - Revenue breakdown (Donut)
- **Filters**: Date range, ticket type, session type
- **Export**: Simulated export button (no real file generation)

### 6. Settings/Configuration (Optional)
- **Purpose**: Event general information
- **Content**: Event name, dates, venue, ticket types/prices, rooms
- **Interaction**: Read-only or simulated edit (no real persistence)
