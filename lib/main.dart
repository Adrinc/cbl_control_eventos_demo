import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:control_eventos_demo/helpers/scroll_behavior.dart';
import 'package:control_eventos_demo/internationalization/internationalization.dart';
import 'package:control_eventos_demo/router/router.dart';
import 'package:control_eventos_demo/theme/theme.dart';
import 'package:provider/provider.dart';
import 'package:control_eventos_demo/providers/providers.dart';
import 'package:control_eventos_demo/helpers/globals.dart';
import 'package:url_strategy/url_strategy.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setPathUrlStrategy();

  // Initialize globals (SharedPreferences for theme)
  await initGlobals();

  GoRouter.optionURLReflectsImperativeAPIs = true;

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => TicketProvider()),
        ChangeNotifierProvider(create: (_) => AttendeeProvider()),
        ChangeNotifierProvider(create: (_) => SessionProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('es');
  ThemeMode _themeMode = AppTheme.themeMode;

  void setLocale(Locale value) => setState(() => _locale = value);
  void setThemeMode(ThemeMode mode) => setState(() {
        _themeMode = mode;
        AppTheme.saveThemeMode(mode);
      });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'TechSummit 2026 - Control de Eventos',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('es', 'MX')],
      theme: ThemeData(
        brightness: Brightness.light,
        dividerColor: Colors.grey,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        dividerColor: Colors.grey,
      ),
      themeMode: _themeMode,
      routerConfig: router,
      scrollBehavior: MyCustomScrollBehavior(),
    );
  }
}
