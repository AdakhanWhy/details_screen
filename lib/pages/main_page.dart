import 'package:flutter/material.dart';
import 'package:home_work1/constants/colors.dart';
import 'package:home_work1/constants/texts.dart';
import 'package:home_work1/pages/details_page.dart';
import 'package:home_work1/pages/home_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;
  bool isHomePage = true;

  void changeHomePage(bool change) {
    setState(() {
      isHomePage = false;
    });
  }

  final List<IconData> _icons = [
    Icons.home_outlined,
    Icons.local_drink_outlined,
    Icons.favorite_outline,
    Icons.notification_add_outlined,
  ];

  final List<Widget> _pages = [DetailsPage()];

  @override
  Widget build(BuildContext context) {
    return isHomePage
        ? HomePage(changeHomePage)
        : Scaffold(
            appBar: AppBar(
              backgroundColor: ColorKeys.primary,

              leading: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  color: ColorKeys.white,
                  size: 18,
                ),
              ),

              title: Text('Details', style: DetailsTextStyle.titleStyle),
              centerTitle: true,

              actions: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.favorite_outline,
                    color: ColorKeys.white,
                    size: 18,
                  ),
                ),
              ],
            ),

            body: _pages[selectedIndex],

            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: Container(
              margin: EdgeInsets.symmetric(horizontal: 24, vertical: 5),
              height: 80,
              decoration: BoxDecoration(
                color: ColorKeys.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  _icons.length,
                  (int idx) => Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: selectedIndex == idx
                          ? ColorKeys.primary
                          : ColorKeys.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: IconButton(
                      onPressed: () {
                        setState(() {
                          selectedIndex = idx;
                        });
                      },
                      icon: Icon(
                        _icons[idx],
                        color: selectedIndex == idx
                            ? ColorKeys.white
                            : ColorKeys.black,
                        size: 25,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
  }
}
