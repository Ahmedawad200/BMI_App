import 'package:flutter/material.dart';

import 'app_theme.dart';

class BmiResult {
  const BmiResult({
    required this.value,
    required this.category,
    required this.message,
    required this.color,
  });

  final double value;
  final String category;
  final String message;
  final Color color;
}

class BmiCalculator {
  BmiCalculator._();

  /// [heightCm] in centimeters, [weightKg] in kilograms.
  static BmiResult calculate({
    required double heightCm,
    required int weightKg,
  }) {
    final heightM = heightCm / 100;
    final bmi = weightKg / (heightM * heightM);

    if (bmi < 18.5) {
      return BmiResult(
        value: bmi,
        category: 'Underweight',
        message: 'Your body weight is lower than normal. Try to eat a bit more.',
        color: AppColors.warning,
      );
    } else if (bmi < 25) {
      return BmiResult(
        value: bmi,
        category: 'Normal',
        message: 'You Have a Normal Body Weight, Good Job.',
        color: AppColors.normal,
      );
    } else if (bmi < 30) {
      return BmiResult(
        value: bmi,
        category: 'Overweight',
        message: 'Your body weight is higher than normal. Try to exercise more.',
        color: AppColors.warning,
      );
    } else {
      return BmiResult(
        value: bmi,
        category: 'Obese',
        message: 'Your body weight is much higher than normal. Consider talking to a doctor.',
        color: AppColors.danger,
      );
    }
  }
}
