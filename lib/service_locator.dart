import 'package:chapmoney/core/services/transaction_ws_services.dart';
import 'package:chapmoney/data/repositories/referral_repository.dart';
import 'package:chapmoney/pages/blocs/referral/referral_bloc.dart';
import 'package:chapmoney/pages/blocs/transfer_preview/transfer_preview_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Network
import '../../core/api/api_client.dart';

// Repositories

// import '../repositories/transaction_repository.dart';
// import '../repositories/user_repository.dart';
// Ajoutez vos autres repositories ici

// BLoCs
import '../../core/theme/bloc/theme_bloc.dart';
import '../../core/theme/theme_repository.dart';
import 'core/locale/bloc/locale_bloc.dart';
import 'core/services/locale_service.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/country_repository.dart';
import 'data/repositories/currency_repository.dart';
import 'data/repositories/exchange_rate_repository.dart';
import 'data/repositories/transaction_repository.dart';
import 'data/services/transfer_pref_services.dart';
import 'pages/auth/auth_bloc/auth_bloc.dart';
import 'pages/blocs/conversion/conversion_bloc.dart';
import 'pages/blocs/country/country_bloc.dart';
import 'pages/blocs/profile/profile_bloc.dart';
import 'pages/blocs/transfer/transfer_bloc.dart';
import 'pages/blocs/transfer_confirmation/transfer_confirmation_bloc.dart';
import 'pages/blocs/transfer_detail/transfer_detail_bloc.dart';
import 'pages/blocs/transfer_history/transfer_history_bloc.dart';

/// Service Locator pour l'injection de dépendances
///
/// Utilise get_it pour gérer toutes les dépendances de l'application
/// Pattern: Singleton pour l'accès global
final getIt = GetIt.instance;

/// Classe pour initialiser et configurer toutes les dépendances
class ServiceLocator {
  ServiceLocator._();

  /// Initialiser toutes les dépendances
  ///
  /// Doit être appelé dans main() avant runApp()
  static Future<void> init() async {
    // ========== CORE / EXTERNAL ==========

    // SharedPreferences (singleton asynchrone)
    final sharedPreferences = await SharedPreferences.getInstance();
    getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

    // ========== NETWORK ==========

    // ApiClient (singleton)
    getIt.registerLazySingleton<ApiClient>(
      () => _createApiClient(sharedPreferences),
    );

    // ========== REPOSITORIES ==========

    // AuthRepository (singleton)
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepository(
        apiClient: getIt<ApiClient>(),
        prefs: getIt<SharedPreferences>(),
      ),
    );

    // ThemeRepository (singleton)
    getIt.registerLazySingleton<ThemeRepository>(
      () => ThemeRepository(getIt<SharedPreferences>()),
    );

    // CurrencyRepository
    getIt.registerLazySingleton<CurrencyRepository>(
      () => CurrencyRepository(apiClient: getIt<ApiClient>()),
    );

    // ExchangeRateRepository
    getIt.registerLazySingleton<ExchangeRateRepository>(
      () => ExchangeRateRepository(apiClient: getIt<ApiClient>()),
    );

    // TransactionRepository
    getIt.registerLazySingleton<TransactionRepository>(
      () => TransactionRepository(apiClient: getIt<ApiClient>()),
    );

    getIt.registerLazySingleton<CountryRepository>(
      () => CountryRepository(apiClient: getIt<ApiClient>()),
    );

    getIt.registerLazySingleton<ReferralRepository>(
      () => ReferralRepository(apiClient: getIt<ApiClient>()),
    );
    // getIt.registerLazySingleton<TransferRepository>(
    //   () => TransferRepository(apiClient: getIt<ApiClient>()),
    // );

    // TransactionRepository (singleton)
    // getIt.registerLazySingleton<TransactionRepository>(
    //   () => TransactionRepository(apiClient: getIt<ApiClient>()),
    // );

    // UserRepository (singleton)
    // getIt.registerLazySingleton<UserRepository>(
    //   () => UserRepository(apiClient: getIt<ApiClient>()),
    // );

    // Ajoutez vos autres repositories ici...

    // =============SERVICES ==========

    // ✅ TransferPreferencesService
    getIt.registerLazySingleton<TransferPreferencesService>(
      () => TransferPreferencesService(prefs: getIt<SharedPreferences>()),
    );

    // ✅ AJOUTER — WebSocket Service (singleton, une seule connexion)
    getIt.registerLazySingleton<TransactionWsService>(
      () => TransactionWsService(
        baseUrl: 'ws://localhost:8000/api/v1', // ou 'ws://10.0.2.2:8000' en dev
        tokenProvider: () async {
          return getIt<SharedPreferences>().getString('access_token');
        },
      ),
    );

    getIt.registerLazySingleton<LocaleService>(
      () => LocaleService(getIt<SharedPreferences>()),
    );

    // ========== BLOCS / CUBITS ==========

    // AuthBloc (factory - nouvelle instance à chaque fois)
    getIt.registerFactory<AuthBloc>(
      () => AuthBloc(
        authRepository: getIt<AuthRepository>(),
        preferences: getIt<TransferPreferencesService>(),
      ),
    );

    // ThemeBloc (factory)
    getIt.registerFactory<ThemeBloc>(
      () => ThemeBloc(themeRepository: getIt<ThemeRepository>()),
    );

    // ConversionBloc (factory)
    getIt.registerFactory<ConversionBloc>(
      () => ConversionBloc(
        currencyRepository: getIt<CurrencyRepository>(),
        exchangeRateRepository: getIt<ExchangeRateRepository>(),
      ),
    );

    getIt.registerFactory<CountryBloc>(
      () => CountryBloc(countryRepository: getIt<CountryRepository>()),
    );

    getIt.registerFactory<TransferBloc>(
      () => TransferBloc(
        countryRepository: getIt<CountryRepository>(),
        exchangeRateRepository: getIt<ExchangeRateRepository>(),
        preferencesService: getIt<TransferPreferencesService>(),
      ),
    );

    // Transfer Preview bloc
    getIt.registerFactory<TransferPreviewBloc>(
      () => TransferPreviewBloc(
        transactionRepository: getIt<TransactionRepository>(),
      ),
    );

    // Transfer Confirmation bloc
    getIt.registerFactory<TransferConfirmationBloc>(
      () => TransferConfirmationBloc(
        transactionRepository: getIt<TransactionRepository>(),
      ),
    );

    // Transfer Detail bloc
    getIt.registerFactory<TransferDetailBloc>(
      () => TransferDetailBloc(
        transactionRepository: getIt<TransactionRepository>(),
      ),
    );

    // Transfer history bloc
    getIt.registerFactory<TransferHistoryBloc>(
      () => TransferHistoryBloc(
        transactionRepository: getIt<TransactionRepository>(),
        wsService: getIt<TransactionWsService>(),
      ),
    );

    getIt.registerFactory<ProfileBloc>(
      () => ProfileBloc(authRepository: getIt<AuthRepository>()),
    );

    getIt.registerFactory(() => LocaleBloc(getIt<LocaleService>()));

    getIt.registerFactory<ReferralBloc>(
      () => ReferralBloc(referralRepository: getIt<ReferralRepository>()),
    );

    // Ajoutez vos autres BLoCs ici...

    // ========== USE CASES (Optionnel) ==========

    // Si vous utilisez l'architecture Clean, ajoutez vos use cases ici
    // getIt.registerLazySingleton<LoginUseCase>(
    //   () => LoginUseCase(authRepository: getIt<AuthRepository>()),
    // );
  }

  /// Créer l'ApiClient avec tous les intercepteurs configurés
  static ApiClient _createApiClient(SharedPreferences prefs) {
    return ApiClientBuilder()
        .withAccessToken(() async {
          final token = prefs.getString('access_token');
          return token;
        })
        .withRefreshToken(() async {
          // Refresh token logic
          final authRepo = getIt<AuthRepository>();
          return await authRepo.refreshAccessToken();
        })
        .onRefreshFailed(() async {
          // Déconnecter l'utilisateur si le refresh échoue
          final authRepo = getIt<AuthRepository>();
          await authRepo.logout();
          // TODO: Naviguer vers login screen
          // Vous pouvez utiliser un NavigationService ici
        })
        // .withConnectivityCheck(() async {
        //   // Optionnel: Vérifier la connectivité avec connectivity_plus
        //   final result = await Connectivity().checkConnectivity();
        //   return result != ConnectivityResult.none;
        // })
        .enableVerboseLogging() // Automatiquement désactivé en release
        // .enableCache() // Décommenter pour activer le cache
        .build();
  }

  /// Réinitialiser toutes les dépendances
  ///
  /// Utile pour les tests ou pour déconnecter l'utilisateur
  static Future<void> reset() async {
    await getIt.reset();
  }

  /// Réinitialiser les dépendances liées à l'authentification
  ///
  /// Appelé lors de la déconnexion
  //   static Future<void> resetAuth() async {
  //     // Réinitialiser les BLoCs
  //     if (getIt.isRegistered<AuthBloc>()) {
  //       await getIt.resetLazySingleton<AuthBloc>();
  //     }

  //     // Vous pouvez réinitialiser d'autres services ici
  //     // par exemple: les repositories qui dépendent de l'utilisateur connecté
  //   }
}

// ========== EXTENSIONS UTILES ==========

/// Extension pour accéder facilement aux dépendances
extension ServiceLocatorExtension on GetIt {
  /// Accéder à ApiClient
  ApiClient get apiClient => get<ApiClient>();

  /// Accéder à SharedPreferences
  SharedPreferences get prefs => get<SharedPreferences>();

  /// Accéder à AuthRepository
  AuthRepository get authRepository => get<AuthRepository>();

  /// Accéder à ThemeRepository
  ThemeRepository get themeRepository => get<ThemeRepository>();

  // Ajoutez vos extensions ici...
}
