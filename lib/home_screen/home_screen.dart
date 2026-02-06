import 'package:evently_app/home_screen/addEvent/addEvent.dart';
import 'package:evently_app/home_screen/taps/favorite/favoriteTap.dart';
import 'package:evently_app/home_screen/taps/home/homeTap.dart';
import 'package:evently_app/home_screen/taps/profile_tap/profile_tap.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String RoutName = 'HomeScreen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<Widget> tapsList = [homeTap(), favoraitTap(), ProfileTap()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomSheet: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          selectedIndex = index;
          setState(() {});
        },
        items: [
          itemInBottomNavBar(
            index: 0,
            unSelectedicon: Icon(Icons.home_outlined, size: 25),
            selectedIcon: Icon(Icons.home, size: 25),
            label: AppLocalizations.of(context)!.home,
          ),
          itemInBottomNavBar(
            index: 1,
            unSelectedicon: Icon(Icons.favorite_border_outlined, size: 25),
            selectedIcon: Icon(Icons.favorite, size: 25),
            label: AppLocalizations.of(context)!.favorite,
          ),
          itemInBottomNavBar(
            index: 2,
            unSelectedicon: Icon(Icons.person_2_outlined, size: 25),
            selectedIcon: Icon(Icons.person, size: 25),
            label: AppLocalizations.of(context)!.profile,
          ),
        ],
      ),

      body: tapsList[selectedIndex],

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ///todo : navigation to addEvent
          Navigator.of(context).pushNamed(addEvent.routeName);
        },
        child: Icon(Icons.add, size: 30, color: Color(0xffffffff)),
      ),
    );
  }

  BottomNavigationBarItem itemInBottomNavBar({
    required Widget selectedIcon,
    required Widget unSelectedicon,
    required int index,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: selectedIndex == index ? selectedIcon : unSelectedicon,
      label: label,
    );
  }
}
