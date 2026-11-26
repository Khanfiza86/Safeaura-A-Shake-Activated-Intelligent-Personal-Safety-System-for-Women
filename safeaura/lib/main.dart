// lib/main.dart
// SafeAura — Entry point

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'theme/app_theme.dart';
import 'services/app_provider.dart';
import 'routes/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  runApp(const SafeAuraApp());
}

class SafeAuraApp extends StatelessWidget {
  const SafeAuraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // ========================================================
        // AUTH PROVIDER
        // ========================================================

        ChangeNotifierProvider(
          create: (_) => AuthProvider(),
        ),

        // ========================================================
        // CONTACTS PROVIDER
        // ========================================================

        ChangeNotifierProvider(
          create: (_) => ContactsProvider(),
        ),

        // ========================================================
        // SOS PROVIDER
        // ========================================================

        ChangeNotifierProvider(
          create: (_) => SosProvider(),
        ),

        // ========================================================
        // ALERTS PROVIDER
        // ========================================================

        ChangeNotifierProvider(
          create: (_) => AlertsProvider(),
        ),

        // ========================================================
        // SETTINGS PROVIDER
        // ========================================================

        ChangeNotifierProvider(
          create: (_) => SettingsProvider(),
        ),
      ],

      // ==========================================================
      // APP
      // ==========================================================

      child: Builder(
        builder: (context) {
          // Get AuthProvider from Provider tree.
          final auth = context.read<AuthProvider>();

          // Pass AuthProvider directly to GoRouter.
          final router = createRouter(auth);

          // ======================================================
          // THEME
          // ======================================================

          final baseTheme = AppTheme.light;

          final theme = baseTheme.copyWith(
            textTheme: GoogleFonts.interTextTheme(
              baseTheme.textTheme,
            ),
          );

          // ======================================================
          // MATERIAL APP
          // ======================================================

          return MaterialApp.router(
            title: 'SafeAura',

            debugShowCheckedModeBanner: false,

            theme: theme,

            routerConfig: router,

            builder: (context, child) {
              final mediaQuery = MediaQuery.of(context);

              return MediaQuery(
                data: mediaQuery.copyWith(
                  textScaler: TextScaler.linear(
                    mediaQuery.textScaleFactor.clamp(
                      0.8,
                      1.2,
                    ),
                  ),
                ),
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
      ),
    );
  }
}