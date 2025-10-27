import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/app_theme.dart';
import 'views/splash/splash_screen.dart';
import 'views/main_navigation.dart';
import 'views/live/live_match_screen.dart';

void main() {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppTheme.darkBackground,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  
  runApp(
    // Wrap the app with ProviderScope for Riverpod
    const ProviderScope(
      child: ToopTVApp(),
    ),
  );
}

/// Main ToopTV Application
class ToopTVApp extends StatelessWidget {
  const ToopTVApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToopTV',
      debugShowCheckedModeBanner: false,
      
      // Apply Dark Theme
      theme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      
      // Initial Route
      initialRoute: '/',
      
      // Route Configuration
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const MainNavigation(),
        '/live-match': (context) => const LiveMatchScreen(),
      },
      
      // Error handling
      builder: (context, child) {
        return MediaQuery(
          // Prevent text scaling from accessibility settings
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(1.0),
          ),
          child: child!,
        );
      },
    );
  }
}
