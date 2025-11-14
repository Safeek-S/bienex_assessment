import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mobile_ecomm_app/data/core/api_constants.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final Box themeBox;

  ThemeCubit({required this.themeBox}) : super(const ThemeState()) {
    _loadTheme();
  }

  void _loadTheme() {
    final isDarkMode = themeBox.get(
      ApiConstants.themeKey,
      defaultValue: false,
    ) as bool;
    emit(state.copyWith(isDarkMode: isDarkMode));
  }

  Future<void> toggleTheme() async {
    final newValue = !state.isDarkMode;
    await themeBox.put(ApiConstants.themeKey, newValue);
    emit(state.copyWith(isDarkMode: newValue));
  }
}
