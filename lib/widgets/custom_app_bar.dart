import 'package:flutter/material.dart';

import '../core/app_theme.dart';

/// A custom app bar widget (NOT the Scaffold's `appBar`).
/// It is placed as the first child of the screen's Column.
///
/// Pass [onThemeChanged] to show the dark / light switch.
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    this.title = 'BMI Calculator',
    this.isDark = true,
    this.onThemeChanged,
  });

  final String title;
  final bool isDark;
  final ValueChanged<bool>? onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      color: context.appBarColor,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (onThemeChanged != null)
            Align(
              alignment: Alignment.centerLeft,
              child: Switch(
                value: isDark,
                onChanged: onThemeChanged,
                thumbColor: const WidgetStatePropertyAll(Colors.white),
                trackColor: WidgetStateProperty.resolveWith(
                  (states) => states.contains(WidgetState.selected)
                      ? AppColors.primary
                      : Colors.grey,
                ),
                trackOutlineColor:
                    const WidgetStatePropertyAll(Colors.transparent),
              ),
            ),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: context.mainText,
            ),
          ),
        ],
      ),
    );
  }
}
