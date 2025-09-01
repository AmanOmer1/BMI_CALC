import 'package:bmi_calculator/constatnts/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/bmi_provider.dart';
import 'screens/input_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => BmiProvider(),
      child: BMICalculatorApp(),
    ),
  );
}

class BMICalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kBackgroundColor,
        primaryColor: kBackgroundColor,
        colorScheme: ThemeData.dark().colorScheme.copyWith(
          secondary: kPinkColor,
        ),
      ),
      home: InputPage(),
    );
  }
}
