import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';

/// Splash Screen professionnel pour PMoney
/// Affiche le logo avec des animations fluides
class SplashScreen extends StatefulWidget {
  /// Durée d'affichage du splash screen
  final Duration duration;

  /// Page de destination après le splash
  final Widget nextScreen;

  /// Fonction à exécuter pendant le splash (ex: initialisation)
  final Future<void> Function()? onInit;

  /// Afficher un indicateur de chargement
  final bool showLoadingIndicator;

  const SplashScreen({
    super.key,
    this.duration = const Duration(seconds: 3),
    required this.nextScreen,
    this.onInit,
    this.showLoadingIndicator = true,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _rotateController;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    // Configuration de la barre de statut
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    _initAnimations();
    _startSplashSequence();
  }

  void _initAnimations() {
    // Animation de fade in
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    // Animation de scale
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    // Animation de rotation subtile pour le cercle
    _rotateController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _rotateAnimation = Tween<double>(begin: 0.0, end: 0.05).animate(
      CurvedAnimation(parent: _rotateController, curve: Curves.easeInOut),
    );
  }

  Future<void> _startSplashSequence() async {
    // Démarrer les animations
    _fadeController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _scaleController.forward();
    _rotateController.forward();

    // Exécuter l'initialisation si fournie
    if (widget.onInit != null) {
      try {
        await widget.onInit!();
      } catch (e) {
        debugPrint('Erreur lors de l\'initialisation: $e');
      }
    }

    setState(() => _isLoading = false);

    // Attendre la durée minimale
    await Future.delayed(widget.duration);

    // Navigation vers l'écran suivant
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              widget.nextScreen,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff121212) : Colors.white,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [const Color(0xff1a1a1a), const Color(0xff0a0a0a)]
                : [Colors.white, const Color(0xfff5f5f5)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Logo animé au centre
              Center(
                child: AnimatedBuilder(
                  animation: Listenable.merge([
                    _fadeAnimation,
                    _scaleAnimation,
                    _rotateAnimation,
                  ]),
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Transform.rotate(
                        angle: _rotateAnimation.value,
                        child: Opacity(
                          opacity: _fadeAnimation.value,
                          child: child,
                        ),
                      ),
                    );
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo
                      Hero(
                        tag: 'app_logo',
                        child: Image.asset(
                          'assets/images/chm_logo.png',
                          width: 200,
                          height: 200,
                          fit: BoxFit.contain,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Texte de bienvenue (optionnel)
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: Text(
                          'Chapmoney',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: Text(
                          "Envoyez de l’argent rapidement et en toute sécurité",
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.7)
                                : Colors.black54,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Indicateur de chargement en bas
              if (widget.showLoadingIndicator)
                Positioned(
                  bottom: 60,
                  left: 0,
                  right: 0,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        if (_isLoading)
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                const Color(0xff0075e3),
                              ),
                            ),
                          )
                        else
                          Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 24,
                          ),
                        const SizedBox(height: 16),
                        Text(
                          _isLoading ? 'Chargement...' : 'Prêt !',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.6)
                                : Colors.black45,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Version de l'app en bas
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Text(
                    'Version 1.0.0',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.4)
                          : Colors.black38,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Version simplifiée du splash screen sans animations
class SimpleSplashScreen extends StatefulWidget {
  final Duration duration;
  final Widget nextScreen;
  final Future<void> Function()? onInit;

  const SimpleSplashScreen({
    super.key,
    this.duration = const Duration(seconds: 2),
    required this.nextScreen,
    this.onInit,
  });

  @override
  State<SimpleSplashScreen> createState() => _SimpleSplashScreenState();
}

class _SimpleSplashScreenState extends State<SimpleSplashScreen> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    if (widget.onInit != null) {
      await widget.onInit!();
    }

    await Future.delayed(widget.duration);

    if (mounted) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => widget.nextScreen));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xff121212) : Colors.white,
      body: Center(
        child: Image.asset(
          'assets/images/logo_pmoney.png',
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}
