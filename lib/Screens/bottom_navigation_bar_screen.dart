import 'package:dinexo/Screens/activity_screen.dart';
import 'package:dinexo/Utils/constants.dart';
import 'package:dinexo/Screens/profile.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class NavigationBar extends StatefulWidget {
  static List<Widget> _widgetOptions = <Widget>[
    ActivityScreen(),
    Container(),
    ProfileScreen(),
  ];


  @override
  _NavigationBarState createState() => _NavigationBarState();
}

class _NavigationBarState extends State<NavigationBar> {
  bool isTapped = false;

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      isTapped = !isTapped;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: NavigationBar._widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 8, spreadRadius: 0)
        ]),
        height: 10.0.h,
        child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: Kolors.Kcyan,
            selectedIconTheme: IconThemeData(color: Kolors.Kcyan),
            // fixedColor: Colors.red,
            elevation: 0,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                // activeIcon: Icon(
                //   Icons.home_max_outlined,
                //   color: Colors.red,
                // ),
                icon: Icon(Icons.bug_report),
                label: 'Activity',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.search,
                  color: Colors.black,
                ),
                label: 'Notifications',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  Icons.person,
                  color: Colors.black,
                ),
                label: 'Profile',
              ),
            ],
            onTap: _onItemTapped,
            currentIndex: _selectedIndex),
      ),
    );
  }
}
