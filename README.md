BMI Calculator

A clean BMI (Body Mass Index) calculator built with Flutter. Pick your gender, set your height with a slider, adjust weight and age, and get your BMI with a clear category and message. Includes a dark theme and a light theme you can switch between instantly.

Features
Home screen with gender selection, height slider, and weight / age counters
Result screen showing the BMI value, category (Underweight, Normal, Overweight, Obese), and a short message
Dark and light themes with a toggle switch in the app bar
Custom app bar widget (not the Scaffold appBar)
Reusable widgets for cards, counters, and buttons
No third-party packages
BMI Categories
BMI	Category
Below 18.5	Underweight
18.5 to 24.9	Normal
25 to 29.9	Overweight
30 or more	Obese

Formula: BMI = weight (kg) / height (m)^2

Screenshots
Home (dark)	Result (dark)	Home (light)
Home dark	Result dark	Home light

Add your screenshots to a screenshots/ folder with the names above.

Project Structure
lib/
├── main.dart                 # App entry point and theme switching
├── core/
│   ├── app_theme.dart        # Colors, light and dark themes
│   └── bmi_calculator.dart   # BMI calculation and result model
├── screens/
│   ├── home_screen.dart      # Input screen
│   └── result_screen.dart    # Result screen
└── widgets/
    ├── custom_app_bar.dart   # Custom app bar with theme switch
    ├── gender_card.dart      # Male / Female selection card
    ├── height_card.dart      # Height slider card
    ├── counter_card.dart     # Weight / Age counter card
    └── bottom_button.dart    # Calculate / Re-Calculate button
Getting Started
Prerequisites
Flutter SDK (stable channel)
An emulator, a simulator, or a physical device
Run the app
bash
# 1. Clone the repository
git clone https://github.com/Ahmedawad200/BMI_App.git
cd BMI_App

# 2. Get dependencies
flutter pub get

# 3. Run
flutter run
If this repository contains only the lib folder, create a new project and replace its lib folder:

flutter run
Tech Stack
Flutter (Material 3)
Dart
Colors
Use	Color
Dark background	#1C2135
Dark app bar	#24263B
Primary	#3D82E8
