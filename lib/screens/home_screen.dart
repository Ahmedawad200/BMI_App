import 'package:flutter/material.dart';

import '../core/bmi_calculator.dart';
import '../widgets/bottom_button.dart';
import '../widgets/counter_card.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/gender_card.dart';
import '../widgets/height_card.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;
  double height = 150;
  int weight = 60;
  int age = 26;

  void _calculate() {
    final result = BmiCalculator.calculate(heightCm: height, weightKg: weight);
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => ResultScreen(result: result)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              isDark: widget.isDark,
              onThemeChanged: widget.onThemeChanged,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Row(
                        children: [
                          Expanded(
                            child: GenderCard(
                              label: 'Male',
                              icon: Icons.male,
                              selected: isMale,
                              onTap: () => setState(() => isMale = true),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GenderCard(
                              label: 'Female',
                              icon: Icons.female,
                              selected: !isMale,
                              onTap: () => setState(() => isMale = false),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      flex: 2,
                      child: HeightCard(
                        height: height,
                        onChanged: (v) => setState(() => height = v),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      flex: 2,
                      child: Row(
                        children: [
                          Expanded(
                            child: CounterCard(
                              label: 'Weight',
                              value: weight,
                              onIncrement: () => setState(() {
                                if (weight < 300) weight++;
                              }),
                              onDecrement: () => setState(() {
                                if (weight > 10) weight--;
                              }),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CounterCard(
                              label: 'Age',
                              value: age,
                              onIncrement: () => setState(() {
                                if (age < 120) age++;
                              }),
                              onDecrement: () => setState(() {
                                if (age > 1) age--;
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            BottomButton(label: 'Calculate', onTap: _calculate),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(child: SizedBox(height: 16)),
    );
  }
}
