import 'package:chapmoney/pages/auth/login_screen.dart';
import 'package:chapmoney/pages/main/main_screen.dart';
import 'package:chapmoney/pages/widgets/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/bloc/theme_bloc.dart';
import 'core/theme/bloc/theme_state.dart';
import 'pages/auth/auth_bloc/auth_bloc.dart';
import 'pages/auth/auth_bloc/auth_event.dart';
import 'pages/auth/auth_bloc/auth_state.dart';
import 'pages/auth/signup_sceen.dart';
import 'pages/home/home_screen.dart';
import 'pages/splash/splash_screen.dart';
import 'service_locator.dart';

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        return ScreenUtilInit(
          designSize: const Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Chapmoney',
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: themeState.themeMode,

              // Routes
              routes: {
                '/': (context) => const AuthenticationWrapper(),
                '/login': (context) => const LoginScreen(),
                '/signup': (context) => BlocProvider(
                  create: (context) => getIt<AuthBloc>(),
                  child: const SignUpScreen(),
                ),
                '/main': (context) => const MainScreen(),
              },

              initialRoute: '/',
            );
          },
        );
      },
    );
  }
}

/// Wrapper pour gérer l'état d'authentification
class AuthenticationWrapper extends StatelessWidget {
  const AuthenticationWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return state.when(
          // État initial - Afficher splash avec vérification
          initial: () {
            // Déclencher la vérification de l'authentification
            context.read<AuthBloc>().add(const AuthEvent.checkRequested());

            return LoadingScreen(message: 'Initialisation...');
          },

          // Chargement - Afficher splash
          loading: () {
            return LoadingScreen(
              message: 'Vérification de l\'authentification...',
            );
          },

          // Utilisateur authentifié - Aller à l'accueil
          authenticated: (user) {
            return const MainScreen();
          },

          // Non authentifié - Afficher le login
          unauthenticated: () {
            return const LoginScreen();
          },

          // Erreur - Afficher le login
          error: (message) {
            // L'erreur est déjà affichée dans le LoginScreen via listener
            return const LoginScreen();
          },

          // Inscription réussie - Auto-login en cours
          signUpSuccess: (user) {
            return SplashScreen(
              duration: const Duration(seconds: 1),
              showLoadingIndicator: true,
              onInit: () async {},
              nextScreen: HomeScreen(onProfileTap: () {}, onHistoryTap: () {}),
            );
          },
        );
      },
    );
  }
}
