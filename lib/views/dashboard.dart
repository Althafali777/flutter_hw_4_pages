//import 'package:convex_bottom_bar_renew/convex_bottom_bar_renew.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hw_4_pages/views/calls.dart';
import 'package:flutter_hw_4_pages/views/chats.dart';
import 'package:flutter_hw_4_pages/views/communities.dart';
import 'package:flutter_hw_4_pages/views/update.dart';
import 'package:flutter_hw_4_pages/views/you.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int current_index = 0;

  List<Widget> pages = [Chats(), Update(), Communities(), Calls(), You()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[current_index],
      // bottomNavigationBar: BottomNavigationBar(
      //   onTap: (index_value) {
      //     setState(() {
      //       current_index = index_value;
      //     });
      //   },
      //   currentIndex: current_index,
      //   backgroundColor: Colors.green,
      //   type: BottomNavigationBarType.fixed,
      //   selectedFontSize: 15,
      //   unselectedFontSize: 12,
      //   selectedItemColor: Colors.white,
      //   unselectedItemColor: Colors.black,
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.wechat_outlined),
      //       label: "Chats",
      //     ),
      //     BottomNavigationBarItem(icon: Icon(Icons.update), label: "Updates"
      //     ),
      //     BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: "Communities",
      //     ),
      //     BottomNavigationBarItem(icon: Icon(Icons.call), label: "Calls"
      //     ),
      //     BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined), label: "You",
      //     ),
      //   ],
      // ),
      // bottomNavigationBar: CurvedNavigationBar(
      //   onTap: (value) {
      //     setState(() {
      //       current_index=value;
      //     });
      //   },
      //   backgroundColor: Colors.white,
      //   color: Colors.green,
      //   items: [
      //     CurvedNavigationBarItem(
      //       child: Icon(Icons.wechat, color: Colors.white),
      //       label: "Chats",
      //       labelStyle: TextStyle(color: Colors.white),
      //     ),
      //     CurvedNavigationBarItem(
      //       child: Icon(Icons.update, color: Colors.white),
      //       label: "Update",
      //       labelStyle: TextStyle(color: Colors.white),
      //     ),
      //     CurvedNavigationBarItem(
      //       child: Icon(Icons.people_sharp, color: Colors.white),
      //       label: "Communities",
      //       labelStyle: TextStyle(color: Colors.white),
      //     ),
      //     CurvedNavigationBarItem(
      //       child: Icon(Icons.call_rounded, color: Colors.white),
      //       label: "Calls",
      //       labelStyle: TextStyle(color: Colors.white),
      //     ),
      //     CurvedNavigationBarItem(
      //       child: Icon(Icons.person_2, color: Colors.white),
      //       label: "You",
      //       labelStyle: TextStyle(color: Colors.white),
      //     ),
      //   ],
      // ),

      // bottomNavigationBar: ConvexAppBar(
      //   backgroundColor: Colors.blueAccent,
      //   activeColor: Colors.white,
      //   color: Colors.black26,
      //   style: TabStyle.react,
      //   onTap: (index) {
      //     setState(() {
      //       current_index=index;
      //     });
      //   },
      //   items: [
      //     TabItem(icon:Icons.wechat_outlined,title: "Chat"),
      //     TabItem(icon:Icons.update,title: "Updates"),
      //     TabItem(icon:Icons.people_alt_outlined,title: "Communities"),
      //     TabItem(icon:Icons.call_rounded,title: "Calls"),
      //     TabItem(icon:Icons.person,title: "You"),
      //
      //
      //   ],
      // ),
    );
  }
}
