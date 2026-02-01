import 'package:flutter/material.dart';
import 'package:home_work1/constants/colors.dart';
import 'package:home_work1/constants/texts.dart';

class HomePage extends StatelessWidget {
  final void Function(bool isHomePage) changeHomePage;

  const HomePage(this.changeHomePage, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 80,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage('assetName')),
            ),
          ),
          Placeholder(),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: ColorKeys.primary.withValues(alpha: 0.8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 52),
                Text(
                  'Elevate your coffee\nexperience at\nKopi Kap',
                  textAlign: TextAlign.center,
                  style: DetailsTextStyle.coffeeTitle.copyWith(
                    color: ColorKeys.white,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'Where coffee meets comfort.',
                  style: DetailsTextStyle.coffeeSubTitle.copyWith(
                    color: ColorKeys.white,
                  ),
                ),
                SizedBox(height: 47),
                SizedBox(
                  width: 315,
                  height: 62,
                  child: ElevatedButton(
                    onPressed: () {
                      changeHomePage(false);
                    },
                    child: Text('Get Started'),
                  ),
                ),
                SizedBox(height: 52),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
