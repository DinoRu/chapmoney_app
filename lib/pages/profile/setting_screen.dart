import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/locale/bloc/locale_bloc.dart';
import '../../core/theme/bloc/theme_bloc.dart';
import '../../core/theme/bloc/theme_event.dart';
import '../../core/theme/bloc/theme_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paramètres'), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section: Apparence
            _buildSectionHeader('Apparence'),
            SizedBox(height: 12.h),
            _buildThemeCard(context),

            SizedBox(height: 32.h),

            // Section: Langue
            _buildSectionHeader('Langue'),
            SizedBox(height: 12.h),
            _buildLanguageCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.bold,
        color: Colors.grey[700],
      ),
    );
  }

  // ============================================
  // THEME CARD
  // ============================================

  Widget _buildThemeCard(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            children: [
              _buildThemeOption(
                context: context,
                title: 'Clair',
                subtitle: 'Thème lumineux',
                icon: Icons.light_mode,
                themeMode: ThemeMode.light,
                currentTheme: state.themeMode,
              ),
              Divider(height: 1),
              _buildThemeOption(
                context: context,
                title: 'Sombre',
                subtitle: 'Thème sombre',
                icon: Icons.dark_mode,
                themeMode: ThemeMode.dark,
                currentTheme: state.themeMode,
              ),
              Divider(height: 1),
              _buildThemeOption(
                context: context,
                title: 'Système',
                subtitle: 'Suivre les paramètres du système',
                icon: Icons.brightness_auto,
                themeMode: ThemeMode.system,
                currentTheme: state.themeMode,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required ThemeMode themeMode,
    required ThemeMode currentTheme,
  }) {
    final isSelected = themeMode == currentTheme;

    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.blue.withValues(alpha: 0.2)
              : Colors.grey.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.blue : Colors.grey[600],
          size: 20.w,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: Colors.blue, size: 24.w)
          : null,
      onTap: () {
        context.read<ThemeBloc>().add(ThemeChanged(themeMode));
      },
    );
  }

  // ============================================
  // LANGUAGE CARD
  // ============================================

  Widget _buildLanguageCard(BuildContext context) {
    return BlocBuilder<LocaleBloc, LocaleState>(
      builder: (context, state) {
        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            children: [
              _buildLanguageOption(
                context: context,
                title: 'Français',
                subtitle: 'French',
                flag: '🇫🇷',
                locale: const Locale('fr'),
                currentLocale: state.locale,
              ),
              Divider(height: 1),
              _buildLanguageOption(
                context: context,
                title: 'English',
                subtitle: 'Anglais',
                flag: '🇬🇧',
                locale: const Locale('en'),
                currentLocale: state.locale,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String flag,
    required Locale locale,
    required Locale currentLocale,
  }) {
    final isSelected = locale.languageCode == currentLocale.languageCode;

    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.blue.withValues(alpha: 0.2)
              : Colors.grey.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Text(flag, style: TextStyle(fontSize: 24.sp)),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: Colors.blue, size: 24.w)
          : null,
      onTap: () {
        context.read<LocaleBloc>().add(LocaleChanged(locale));
      },
    );
  }
}
