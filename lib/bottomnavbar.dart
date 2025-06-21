
import 'package:car_rental_flutter/addcar.dart';
import 'package:car_rental_flutter/chatpage.dart';
import 'package:car_rental_flutter/core/utils/color_utils.dart';
import 'package:car_rental_flutter/homepage.dart';
import 'package:car_rental_flutter/profilepage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BottomNavbar1 extends StatefulWidget {
  const BottomNavbar1({super.key});

  @override
  State<BottomNavbar1> createState() => _BottomNavbar1State();
}

class _BottomNavbar1State extends State<BottomNavbar1> {
  PageController pageController = PageController();
  int index = 0;

  List<BottomNavigationBarItem> bottomNavItemList = [
    const BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
    const BottomNavigationBarItem(
      icon: Icon(Icons.car_rental_outlined),
      label: '',
    ),
    const BottomNavigationBarItem(
      icon: Icon(Icons.chat_bubble_outlined),
      label: '',
    ),
    const BottomNavigationBarItem(icon: Icon(Icons.person_outlined), label: ''),
  ];

  List<Widget> widgets = [
    const Home(),
     AddcarForm(),
    const Chatpage(),
    const Profilepage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView(
        controller: pageController,
        children: widgets,
        onPageChanged: (value) {
          setState(() {
            index = value;
          });
        },
      ),
      bottomNavigationBar: Theme(
        data: ThemeData(splashFactory: NoSplash.splashFactory),
        child: BottomNavigationBar(
          items: bottomNavItemList,
          elevation: 2,
          currentIndex: index,
          backgroundColor: Colors.white,
          unselectedItemColor: greyColor,
          selectedItemColor: primaryColor,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          onTap: (value) {
            setState(() {
              index = value;
              pageController.jumpToPage(value);
            });
          },
        ),
      ),
    );
  }
}