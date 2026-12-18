import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../core/bmi_calculator.dart';
import '../widgets/bottom_button.dart';
import '../widgets/custom_app_bar.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});

  final BmiResult result;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Result',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: context.mainText,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: context.surfaceCard,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: context.isDark
                              ? null
                              : const [
                                  BoxShadow(
                                    color: Color(0x14000000),
                                    blurRadius: 8,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              result.category,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: result.color,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Text(
                              result.value.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: 72,
                                fontWeight: FontWeight.bold,
                                color: context.mainText,
                              ),
                            ),
                            const SizedBox(height: 32),
                            Text(
                              result.message,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 15,
                                color: context.mutedText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            BottomButton(
              label: 'Re - Calculate',
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}
