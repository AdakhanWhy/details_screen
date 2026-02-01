import 'package:flutter/material.dart';
import 'package:home_work1/constants/colors.dart';
import 'package:home_work1/constants/texts.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  final List<String> _sizes = ['S', 'M', 'L'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorKeys.white,
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            height: 226,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage('assets/images/main_photo.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Container(
            margin: EdgeInsets.symmetric(horizontal: 24),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cappuccino', style: DetailsTextStyle.coffeeTitle),
                Text('Chiaro', style: DetailsTextStyle.coffeeSubTitle),

                Row(
                  children: [
                    Icon(Icons.star, color: ColorKeys.yellow, size: 20),
                    SizedBox(width: 3),
                    Text('5.0 ', style: DetailsTextStyle.listTileTitleStyle),
                    Text('(230)'),
                    Spacer(),
                    IconButton(
                      onPressed: () {},
                      style: IconButton.styleFrom(
                        backgroundColor: ColorKeys.grey,
                      ),
                      icon: Icon(
                        Icons.coffee_rounded,
                        color: ColorKeys.primary,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      style: IconButton.styleFrom(
                        backgroundColor: ColorKeys.grey,
                      ),
                      icon: Icon(Icons.coffee_maker, color: ColorKeys.primary),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 5),
          Divider(
            color: ColorKeys.grey,
            thickness: 3,
            indent: 24,
            endIndent: 24,
          ),

          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 24),
            title: Text(
              'Description',
              style: DetailsTextStyle.listTileTitleStyle,
            ),
            subtitle: Text(
              'A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo.. Read More',
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Size', style: DetailsTextStyle.listTileTitleStyle),
                SizedBox(height: 10),

                Row(
                  children: List.generate(
                    _sizes.length,
                    (idx) => Container(
                      margin: EdgeInsets.only(right: 10),
                      width: 105,
                      height: 45,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1, color: Colors.grey),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text(_sizes[idx]),
                    ),
                  ).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
