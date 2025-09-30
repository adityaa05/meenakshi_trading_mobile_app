import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meenakshitrading/shared/utility/utils.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class ThemeModeSwitch extends StatelessWidget {
  const ThemeModeSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        final themeMode = ref.watch(appThemeProvider);
        final value = themeMode == ThemeMode.dark;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(
            children: [
              Icon(
                value ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                color: value ? AppColors.white : AppColors.colorPrimary,
              ),
              8.wGap(),
              Expanded(
                child: Text(
                  value ? "Light Mode" : "Dark Mode",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              GestureDetector(
                onTap: () {
                  ref.read(appThemeProvider.notifier).toggleTheme();
                  ref.read(appThemeProvider.notifier).setSystemUIOverlayStyle();
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 32.0,
                  width: 64.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: value
                        ? AppColors.primarySwatch.shade900
                        : AppColors.white,
                    border: Border.all(
                      color: value ? AppColors.white : AppColors.colorPrimary,
                      width: 2.0,
                    ),
                  ),
                  child: Stack(
                    children: [
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                        top: 4.0,
                        left: value ? 35.0 : 5.0,
                        right: value ? 5.0 : 45.0,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: value
                              ? Icon(
                                  Icons.nightlight_round,
                                  color: AppColors.white,
                                  size: 22.0,
                                  key: UniqueKey(),
                                )
                              : Icon(
                                  Icons.wb_sunny,
                                  color: AppColors.warningColor,
                                  size: 22.0,
                                  key: UniqueKey(),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
