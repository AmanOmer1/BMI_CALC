import 'package:bmi_calculator/constatnts/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bmi_calculator/models/bmi_provider.dart';
import '../widgets/gender_card.dart';
import '../widgets/reusable_card.dart';
import '../widgets/round_icon_button.dart';
import '../widgets/bottom_button.dart';
import 'result_page.dart';

class InputPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bmiProvider = Provider.of<BmiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI CALCULATOR"),
        centerTitle: true,
        backgroundColor: kBackgroundColor,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Gender selection cards row
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GenderCard(
                    gender: Gender.male,
                    selected: bmiProvider.selectedGender == Gender.male,
                    onTap: () => bmiProvider.selectGender(Gender.male),
                  ),
                ),
                Expanded(
                  child: GenderCard(
                    gender: Gender.female,
                    selected: bmiProvider.selectedGender == Gender.female,
                    onTap: () => bmiProvider.selectGender(Gender.female),
                  ),
                ),
              ],
            ),
          ),
          // Height slider card
          Expanded(
            child: ReusableCard(
              color: kActiveCardColor,
              cardChild: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('HEIGHT', style: kLabelTextStyle),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        bmiProvider.height.toString(),
                        style: kNumberTextStyle,
                      ),
                      Text(' cm', style: kLabelTextStyle),
                    ],
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: Colors.white,
                      inactiveTrackColor: kInactiveCardColor,
                      thumbColor: kPinkColor,
                      overlayColor: kPinkColor.withAlpha(0x29),
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 15,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 30,
                      ),
                    ),
                    child: Slider(
                      value: bmiProvider.height.toDouble(),
                      min: 100.0,
                      max: 250.0,
                      onChanged:
                          (value) => bmiProvider.setHeight(value.round()),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Weight and Age row
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: ReusableCard(
                    color: kActiveCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('WEIGHT', style: kLabelTextStyle),
                        Text(
                          bmiProvider.weight.toString(),
                          style: kNumberTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(
                              icon: Icons.remove,
                              onPressed: bmiProvider.decrementWeight,
                            ),
                            const SizedBox(width: 10),
                            RoundIconButton(
                              icon: Icons.add,
                              onPressed: bmiProvider.incrementWeight,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ReusableCard(
                    color: kActiveCardColor,
                    cardChild: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('AGE', style: kLabelTextStyle),
                        Text(
                          bmiProvider.age.toString(),
                          style: kNumberTextStyle,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIconButton(
                              icon: Icons.remove,
                              onPressed: bmiProvider.decrementAge,
                            ),
                            const SizedBox(width: 10),
                            RoundIconButton(
                              icon: Icons.add,
                              onPressed: bmiProvider.incrementAge,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Calculate Button
          BottomButton(
            buttonTitle: 'CALCULATE YOUR BMI',
            onTap: () {
              final bmi = bmiProvider.calculateBmi();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ResultPage(bmi: bmi)),
              );
            },
          ),
        ],
      ),
    );
  }
}
