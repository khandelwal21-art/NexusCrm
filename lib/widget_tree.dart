import 'package:flutter/material.dart';
import 'package:nexuscrm/screens/addSell_screen.dart';
import 'package:nexuscrm/screens/dashboard_screen.dart';
import 'package:nexuscrm/screens/autodialer_widget.dart';
import 'package:nexuscrm/screens/marketing_screen.dart';
import 'package:nexuscrm/screens/productivity_screen.dart';
import 'package:nexuscrm/screens/project_screen.dart';
import 'package:nexuscrm/screens/timeSheet_screen.dart';
import 'package:nexuscrm/screens/user_screen.dart';
import 'package:nexuscrm/widgets/kIconBtn.dart';
import 'package:nexuscrm/widgets/screen_widgets/kDrawer.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({Key? key}) : super(key: key);

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  int selectedIndex = 0;
  int? selectedChildIndex;

  final List<Widget> screens = [
    DashboardScreen(),
    UserScreen(),
    ProductivityScreen(),
    AutoDialerWidget(),
    MarketingScreen(),
    TimesheetScreen(),
    ProjectScreen(),
    AddSellScreen(),
  ];

  void _onDrawerTap(int parentIndex, int? childIndex) {
    setState(() {
      selectedIndex = parentIndex;
      selectedChildIndex = childIndex;
    });

    Navigator.pop(context); // Close drawer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(75),
        child: AppBar(
          elevation: 15,
          centerTitle: false,
          flexibleSpace: Container(
            padding: const EdgeInsets.only(left: 55,top: 15),
            height: 115,
            width: double.infinity,
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Center Title
                const Text(
                  "Admin",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                // Action Icons
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Row(
                    children: [
                      KIconBtn(
                        icons: Icons.light_mode,
                        onPressed: () {},
                      ),
                      const SizedBox(width: 8),
                      KIconBtn(
                        icons: Icons.notification_add_outlined,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      drawer: Drawer(
        width: 250,
        backgroundColor: Colors.black,
        child: Kdrawer(
          selectedIndex: selectedIndex,
          onItemTap: _onDrawerTap,
        ),
      ),
      body: screens[selectedIndex],
    );
  }
}
