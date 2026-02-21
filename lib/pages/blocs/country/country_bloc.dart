import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/country_models.dart';
import '../../../data/repositories/country_repository.dart';

part 'country_event.dart';
part 'country_state.dart';
part 'country_bloc.freezed.dart';

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final CountryRepository _countryRepository;
  Timer? _debounceTimer;
  static const _debounceDuration = Duration(milliseconds: 500);

  CountryBloc({required CountryRepository countryRepository})
    : _countryRepository = countryRepository,
      super(const CountryState.initial()) {
    on<CountryEvent>((event, emit) async {
      await event.map(
        loadCountries: (e) => _onLoadCountries(e, emit),
        loadCountriesByCurrency: (e) => _onLoadCountriesByCurrency(e, emit),
        searchCountries: (e) => _onSearchCountries(e, emit),
        selectCountry: (e) => _onSelectCountry(e, emit),
        refreshCountries: (e) => _onRefreshCountries(e, emit),
        clearSelection: (e) => _onClearSelection(e, emit),
      );
    });
  }

  Future<void> _onLoadCountries(
    _LoadCountries event,
    Emitter<CountryState> emit,
  ) async {
    emit(const CountryState.loading());

    try {
      final countries = await _countryRepository.getCountriesWithMethods(
        limit: event.limit,
        offset: event.offset,
      );

      emit(
        CountryState.loaded(
          countries: countries,
          filteredCountries: countries,
          selectedCountry: null,
          searchQuery: '',
        ),
      );
    } catch (e) {
      emit(CountryState.error(message: e.toString()));
    }
  }

  Future<void> _onLoadCountriesByCurrency(
    _LoadCountriesByCurrency event,
    Emitter<CountryState> emit,
  ) async {
    emit(const CountryState.loading());

    try {
      final countries = await _countryRepository.getCountriesByCurrency(
        currencyId: event.currencyId,
      );

      emit(
        CountryState.loaded(
          countries: countries,
          filteredCountries: countries,
          selectedCountry: null,
          searchQuery: '',
        ),
      );
    } catch (e) {
      emit(CountryState.error(message: e.toString()));
    }
  }

  Future<void> _onSearchCountries(
    _SearchCountries event,
    Emitter<CountryState> emit,
  ) async {
    final currentState = state;

    if (currentState is! _Loaded) return;

    // Update search query immediately
    emit(currentState.copyWith(searchQuery: event.query));

    // Cancel previous debounce
    _debounceTimer?.cancel();

    if (event.query.isEmpty) {
      // No search - show all countries
      emit(currentState.copyWith(filteredCountries: currentState.countries));
      return;
    }

    // Debounce search
    final completer = Completer<void>();
    _debounceTimer = Timer(_debounceDuration, () {
      completer.complete();
    });

    await completer.future;

    if (!emit.isDone) {
      // Filter countries locally
      final query = event.query.toLowerCase();
      final filtered = currentState.countries.where((country) {
        return country.name.toLowerCase().contains(query) ||
            country.codeIso.toLowerCase().contains(query) ||
            (country.currency?.code.toLowerCase().contains(query) ?? false);
      }).toList();

      emit(currentState.copyWith(filteredCountries: filtered));
    }
  }

  Future<void> _onSelectCountry(
    _SelectCountry event,
    Emitter<CountryState> emit,
  ) async {
    final currentState = state;

    if (currentState is! _Loaded) return;

    emit(currentState.copyWith(selectedCountry: event.country));
  }

  Future<void> _onRefreshCountries(
    _RefreshCountries event,
    Emitter<CountryState> emit,
  ) async {
    // Don't show loading on refresh
    try {
      final countries = await _countryRepository.getCountriesWithMethods();

      final currentState = state;
      if (currentState is _Loaded) {
        emit(
          currentState.copyWith(
            countries: countries,
            filteredCountries: countries,
          ),
        );
      } else {
        emit(
          CountryState.loaded(
            countries: countries,
            filteredCountries: countries,
            selectedCountry: null,
            searchQuery: '',
          ),
        );
      }
    } catch (e) {
      // Keep current state on refresh error
      if (state is! _Loaded) {
        emit(CountryState.error(message: e.toString()));
      }
    }
  }

  Future<void> _onClearSelection(
    _ClearSelection event,
    Emitter<CountryState> emit,
  ) async {
    final currentState = state;

    if (currentState is! _Loaded) return;

    emit(currentState.copyWith(selectedCountry: null));
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
