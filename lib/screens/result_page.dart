import 'package:bmi_calculator/constatnts/colors.dart';
import 'package:flutter/material.dart';

import '../widgets/bottom_button.dart';

class ResultPage extends StatelessWidget {
  final double bmi;

  const ResultPage({required this.bmi});

  // Helper to determine BMI category and status text
  String getResultStatus() {
    if (bmi < 18.5) return "UNDERWEIGHT";
    if (bmi < 25) return "NORMAL";
    if (bmi < 30) return "OVERWEIGHT";
    return "OBESE";
  }

  String getResultMessage() {
    if (bmi < 18.5) {
      return "You are underweight. Try to eat more nutritious food.";
    } else if (bmi < 25) {
      return "You have a normal body weight. Good job!";
    } else if (bmi < 30) {
      return "You are overweight. Try to exercise more.";
    } else {
      return "You have obesity. Please consult your doctor.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final resultStatus = getResultStatus();
    final resultMessage = getResultMessage();

    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI CALCULATOR'),
        centerTitle: true,
        backgroundColor: kBackgroundColor,
        elevation: 0,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 18.0, left: 18),
            child: Text('Your Result', style: kTitleTextStyle),
          ),
          Expanded(
            flex: 5,
            child: Container(
              margin: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: kActiveCardColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    resultStatus,
                    style:
                        resultStatus == "NORMAL"
                            ? kResultTextStyle
                            : kLabelTextStyle.copyWith(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                  ),
                  const SizedBox(height: 24),
                  Text(bmi.toStringAsFixed(1), style: kNumberTextStyle),
                  const SizedBox(height: 24),
                  const Text("Normal BMI range:", style: kLabelTextStyle),
                  const SizedBox(height: 6),
                  Text("18.5 - 25 kg/m²", style: kBodyTextStyle),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      resultMessage,
                      style: kBodyTextStyle,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 30),
                  // SAVE RESULT button (no logic, just UI for now)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kInactiveCardColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 44,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "SAVE RESULT",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          BottomButton(
            buttonTitle: "RE-CALCULATE YOUR BMI",
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
