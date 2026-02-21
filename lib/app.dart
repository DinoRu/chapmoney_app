import 'package:chapmoney/app_view.dart';
import 'package:chapmoney/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/locale/bloc/locale_bloc.dart';
import 'core/theme/bloc/theme_bloc.dart';
import 'core/theme/bloc/theme_event.dart';
// import 'core/theme/theme_repository.dart';
import 'pages/auth/auth_bloc/auth_bloc.dart';
import 'pages/blocs/country/country_bloc.dart';
import 'pages/blocs/transfer/transfer_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ThemeBloc - factory depuis get_it
        BlocProvider<ThemeBloc>(
          create: (context) =>
              getIt<ThemeBloc>()..add(const ThemeLoadStarted()),
        ),

        // LocaleeBloc - factory depuis get_it
        BlocProvider<LocaleBloc>(create: (context) => getIt<LocaleBloc>()),
        // AuthBloc - factory depuis get_it
        BlocProvider<AuthBloc>(create: (context) => getIt<AuthBloc>()),

        BlocProvider<CountryBloc>(create: (context) => getIt<CountryBloc>()),

        BlocProvider<TransferBloc>(create: (context) => getIt<TransferBloc>()),
      ],
      child: const AppView(),
    );
  }
}
