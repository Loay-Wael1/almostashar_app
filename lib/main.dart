import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/welcome_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/client_register_screen.dart';
import 'screens/auth/lawyer_register_step1_screen.dart';
import 'screens/auth/lawyer_register_step2_screen.dart';
import 'screens/auth/lawyer_pending_screen.dart';
import 'screens/client/client_shell.dart';
import 'screens/lawyer/lawyer_shell.dart';

void main() {
  runApp(const AlMostasharApp());
}

class AlMostasharApp extends StatelessWidget {
  const AlMostasharApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'المستشار',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // RTL Support for Arabic
      locale: const Locale('ar', 'EG'),
      supportedLocales: const [
        Locale('ar', 'EG'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: '/splash',
      onGenerateRoute: (settings) {
        // Custom page route with Hero animation support
        Widget page;
        
        switch (settings.name) {
          case '/splash':
            page = const SplashScreenWrapper();
            break;
          case '/welcome':
            page = const WelcomeScreenWrapper();
            break;
          case '/login':
            page = const LoginScreenWrapper();
            break;
          case '/client-register':
            page = const ClientRegisterWrapper();
            break;
          case '/lawyer-register-1':
            page = const LawyerRegister1Wrapper();
            break;
          case '/lawyer-register-2':
            page = const LawyerRegister2Wrapper();
            break;
          case '/lawyer-pending':
            page = const LawyerPendingWrapper();
            break;
          case '/client-app':
            page = const ClientShell();
            break;
          case '/lawyer-app':
            page = const LawyerShell();
            break;
          default:
            page = const WelcomeScreenWrapper();
        }
        
        return PageRouteBuilder(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 500),
          reverseTransitionDuration: const Duration(milliseconds: 400),
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        );
      },
    );
  }
}

// Wrapper widgets for navigation

class SplashScreenWrapper extends StatelessWidget {
  const SplashScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return SplashScreen(
      onComplete: () {
        Navigator.of(context).pushReplacementNamed('/welcome');
      },
    );
  }
}

class WelcomeScreenWrapper extends StatelessWidget {
  const WelcomeScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return WelcomeScreen(
      onLogin: () => Navigator.of(context).pushNamed('/login'),
      onClientRegister: () => Navigator.of(context).pushNamed('/client-register'),
      onLawyerRegister: () => Navigator.of(context).pushNamed('/lawyer-register-1'),
    );
  }
}

class LoginScreenWrapper extends StatelessWidget {
  const LoginScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return LoginScreen(
      onBack: () => Navigator.of(context).pop(),
      onLogin: () => Navigator.of(context).pushNamedAndRemoveUntil('/client-app', (route) => false),
      onRegister: () => Navigator.of(context).pushNamed('/client-register'),
    );
  }
}

class ClientRegisterWrapper extends StatelessWidget {
  const ClientRegisterWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return ClientRegisterScreen(
      onBack: () => Navigator.of(context).pop(),
      onRegister: () => Navigator.of(context).pushNamedAndRemoveUntil('/client-app', (route) => false),
    );
  }
}

class LawyerRegister1Wrapper extends StatelessWidget {
  const LawyerRegister1Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return LawyerRegisterStep1Screen(
      onBack: () => Navigator.of(context).pop(),
      onNext: () => Navigator.of(context).pushNamed('/lawyer-register-2'),
    );
  }
}

class LawyerRegister2Wrapper extends StatelessWidget {
  const LawyerRegister2Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return LawyerRegisterStep2Screen(
      onBack: () => Navigator.of(context).pop(),
      onSubmit: () => Navigator.of(context).pushReplacementNamed('/lawyer-pending'),
    );
  }
}

class LawyerPendingWrapper extends StatelessWidget {
  const LawyerPendingWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return LawyerPendingScreen(
      onGoToLogin: () => Navigator.of(context).pushReplacementNamed('/login'),
    );
  }
}
