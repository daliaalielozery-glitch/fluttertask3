import 'package:flutter/material.dart';
import 'package:thirdfluttertask/widgets/gender_container.dart';
import 'package:thirdfluttertask/widgets/weight_age_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = false;
  bool isFemale = false;
  int height = 100;
  int weight = 30;
  int age = 20;
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C2135),
      appBar: AppBar(
        backgroundColor: Color(0xff24263B),
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 21),
        child: Column(
          children: [
            //Gender Raw
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GenderContainer(
                  title: "Male",
                  icon: Icons.male,
                  color: isMale ? Colors.lightBlue[300] : Color(0xff24263B),
                  onTap: () {
                    setState(() {
                      isFemale = false;
                      isMale = true;
                    });
                  },
                ),
                SizedBox(width: 9),
                GenderContainer(
                  title: "Female",
                  icon: Icons.female,
                  color: isFemale ? Colors.pink[300] : Color(0xff24263B),
                  onTap: () {
                    setState(() {
                      isMale = false;
                      isFemale = true;
                    });
                  },
                ),
              ],
            ),
            //Height container
            SizedBox(height: 25),
            Container(
              height: 189,
              width: 319,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xff333244),
              ),

              child: Column(
                children: [
                  Text(
                    "Height",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: height.toString(),
                          style: TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        TextSpan(
                          text: "cm",
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Slider(
                    min: 0,
                    max: 300,
                    activeColor: Color(0xffE83D67),
                    value: height.toDouble(),
                    onChanged: (value) {
                      setState(() {
                        height = value.toInt();
                      });
                    },
                  ),
                ],
              ),
            ),
            //weight & Age row
            SizedBox(height: 29),
            Row(
              children: [
                //Weight Container
                WeightAgeContainer(
                  title: "Weight",
                  number: weight,
                  increaseOnTap: () {
                    setState(() {
                      weight++;
                    });
                  },
                  decreaseOnTap: () {
                    if (weight > 30) {
                      setState(() {
                        weight--;
                      });
                    }
                  },
                ),
                SizedBox(width: 9),
                WeightAgeContainer(
                  title: "Age",
                  number: age,
                  increaseOnTap: () {
                    setState(() {
                      age++;
                    });
                  },

                  decreaseOnTap: () {
                    if (age > 15) {
                      setState(() {
                        age--;
                      });
                    }
                  },
                ),

                //Age Container
              ],
            ),
            //Button
            SizedBox(height: 27),
            Container(
              width: double.infinity,
              child: FloatingActionButton(
                onPressed: () {},
                backgroundColor: Color(0xffE83D67),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(12),
                ),
                child: Text(
                  "Calculate",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
