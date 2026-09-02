import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/country_models.dart';
import '../../service_locator.dart';
import '../blocs/country/country_bloc.dart';

/// Example: Country Selector Widget
/// Used in Transfer flow to select source/destination country
class CountrySelectorScreen extends StatelessWidget {
  final String? currencyId;
  final Function(CountryWithMethods)? onCountrySelected;

  const CountrySelectorScreen({
    super.key,
    this.currencyId,
    this.onCountrySelected,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CountryBloc>()
        ..add(
          currencyId != null
              ? CountryEvent.loadCountriesByCurrency(currencyId: currencyId!)
              : const CountryEvent.loadCountries(),
        ),
      child: CountrySelectorView(onCountrySelected: onCountrySelected),
    );
  }
}

class CountrySelectorView extends StatelessWidget {
  final Function(CountryWithMethods)? onCountrySelected;

  const CountrySelectorView({super.key, this.onCountrySelected});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sélectionner un pays'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(60.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: SearchBar(
              hintText: 'Rechercher un pays...',
              onChanged: (query) {
                context.read<CountryBloc>().add(
                  CountryEvent.searchCountries(query: query),
                );
              },
            ),
          ),
        ),
      ),
      body: BlocBuilder<CountryBloc, CountryState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text('Initialisation...')),
            loading: () => const Center(child: CircularProgressIndicator()),
            loaded: (countries, filteredCountries, selectedCountry, query) {
              if (filteredCountries.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 48.w, color: Colors.grey),
                      SizedBox(height: 16.h),
                      Text(
                        query.isEmpty
                            ? 'Aucun pays disponible'
                            : 'Aucun résultat pour "$query"',
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<CountryBloc>().add(
                    const CountryEvent.refreshCountries(),
                  );
                },
                child: ListView.builder(
                  itemCount: filteredCountries.length,
                  itemBuilder: (context, index) {
                    final country = filteredCountries[index];
                    return CountryListTile(
                      country: country,
                      isSelected: selectedCountry?.id == country.id,
                      onTap: () {
                        context.read<CountryBloc>().add(
                          CountryEvent.selectCountry(country: country),
                        );
                        if (onCountrySelected != null) {
                          onCountrySelected!(country);
                        }
                        Navigator.pop(context, country);
                      },
                    );
                  },
                ),
              );
            },
            error: (message) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48.w, color: Colors.red),
                  SizedBox(height: 16.h),
                  Text(
                    message,
                    style: TextStyle(fontSize: 14.sp, color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: () {
                      context.read<CountryBloc>().add(
                        const CountryEvent.loadCountries(),
                      );
                    },
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ========== COUNTRY LIST TILE ==========

class CountryListTile extends StatelessWidget {
  final CountryWithMethods country;
  final bool isSelected;
  final VoidCallback onTap;

  const CountryListTile({
    super.key,
    required this.country,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 48.w,
        height: 48.h,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.15)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Text(
            country.currency?.symbol ?? '',
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      title: Text(
        country.name,
        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${country.currency?.code ?? ''} - ${country.codeIso}',
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
          ),
          if (country.paymentTypes.isNotEmpty ||
              country.receivingTypes.isNotEmpty)
            Row(
              children: [
                if (country.paymentTypes.isNotEmpty) ...[
                  Icon(Icons.payment, size: 14.w, color: Colors.green),
                  SizedBox(width: 4.w),
                  Text(
                    '${country.paymentTypes.length} paiement',
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                  ),
                ],
                if (country.paymentTypes.isNotEmpty &&
                    country.receivingTypes.isNotEmpty)
                  SizedBox(width: 12.w),
                if (country.receivingTypes.isNotEmpty) ...[
                  Icon(
                    Icons.account_balance_wallet,
                    size: 14.w,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '${country.receivingTypes.length} réception',
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                  ),
                ],
              ],
            ),
        ],
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: AppColors.primary, size: 24.w)
          : Icon(Icons.arrow_forward_ios, size: 16.w, color: Colors.grey[400]),
      selected: isSelected,
      selectedTileColor: AppColors.primary.withValues(alpha: 0.05),
      onTap: onTap,
    );
  }
}

// ========== SEARCH BAR WIDGET ==========

class SearchBar extends StatefulWidget {
  final String hintText;
  final Function(String) onChanged;

  const SearchBar({super.key, required this.hintText, required this.onChanged});

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      decoration: InputDecoration(
        hintText: widget.hintText,
        prefixIcon: Icon(Icons.search, size: 24.w),
        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.clear, size: 20.w),
                onPressed: () {
                  _controller.clear();
                  widget.onChanged('');
                },
              )
            : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
        filled: true,
        fillColor: Colors.grey[100],
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      ),
      onChanged: widget.onChanged,
    );
  }
}

// ========== EXAMPLE: Country Picker Bottom Sheet ==========

Future<CountryWithMethods?> showCountryPicker({
  required BuildContext context,
  String? currencyId,
}) async {
  return showModalBottomSheet<CountryWithMethods>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: CountrySelectorScreen(
        currencyId: currencyId,
        onCountrySelected: (country) {
          Navigator.pop(context, country);
        },
      ),
    ),
  );
}
