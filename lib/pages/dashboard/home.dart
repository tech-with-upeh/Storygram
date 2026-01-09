// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, sort_child_properties_last

import 'package:dot_curved_bottom_nav/dot_curved_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:badges/badges.dart' as badges;
import 'package:readmore/readmore.dart';
import 'package:storygram/pages/dashboard/chats.dart';
import 'package:storygram/pages/dashboard/groups.dart';
import 'package:storygram/pages/dashboard/settings.dart';
import 'package:storygram/pages/dashboard/timeline.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  bool like = false;
  int _currentPage = 0;
  ScrollController _scr = ScrollController();

  @override
  Widget build(BuildContext context) {
    final List<Widget> listpages = <Widget>[
      Timeline(),
      Chats(),
      Groups(),
      Settings()
    ];
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);
    Color _retColormode(dark, light) {
      if (mytheme.brightness == Brightness.dark) {
        return dark;
      } else {
        return light;
      }
    }

    return Scaffold(
        appBar:
            (_currentPage == 0) ? myappbar(mytheme, screendim, context) : null,
        bottomNavigationBar: DotCurvedBottomNav(
          scrollController: _scr,
          hideOnScroll: true,
          indicatorColor:
              _retColormode(mytheme.primaryContainer, mytheme.primary),
          backgroundColor: (mytheme.brightness == Brightness.dark)
              ? Colors.white
              : Colors.black,
          animationDuration: const Duration(milliseconds: 300),
          animationCurve: Curves.ease,
          selectedIndex: _currentPage,
          indicatorSize: 5,
          borderRadius: 25,
          height: 70,
          onTap: (index) {
            setState(() => _currentPage = index);
          },
          items: [
            Icon(
              Ionicons.home_outline,
              color: _currentPage == 0
                  ? _retColormode(mytheme.primaryContainer, mytheme.primary)
                  : _retColormode(Colors.black, Colors.white),
            ),
            Icon(
              Ionicons.chatbubbles_outline,
              color: _currentPage == 1
                  ? _retColormode(mytheme.primaryContainer, mytheme.primary)
                  : _retColormode(Colors.black, Colors.white),
            ),
            Icon(
              Ionicons.people_outline,
              color: _currentPage == 2
                  ? _retColormode(mytheme.primaryContainer, mytheme.primary)
                  : _retColormode(Colors.black, Colors.white),
            ),
            Icon(
              Ionicons.settings_outline,
              color: _currentPage == 3
                  ? _retColormode(mytheme.primaryContainer, mytheme.primary)
                  : _retColormode(Colors.black, Colors.white),
            ),
          ],
        ),
        body: listpages.elementAt(_currentPage));
  }
}

AppBar myappbar(mytheme, screendim, context) {
  return AppBar(
    toolbarHeight: 70,
    automaticallyImplyLeading: false,
    scrolledUnderElevation: 100,
    elevation: 8,
    surfaceTintColor: Colors.transparent,
    forceMaterialTransparency: true,
    shadowColor: Colors.transparent,
    title: Center(
      child: SizedBox(
        width: screendim.width * 0.5,
        child: TextField(
          decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: 'Search',
              hintStyle: GoogleFonts.poppins(),
              prefixIcon: Icon(
                Ionicons.search_outline,
                size: 18,
              ),
              border: OutlineInputBorder(
                  borderSide: BorderSide(color: mytheme.primary),
                  borderRadius: BorderRadius.circular(23))),
        ),
      ),
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 45,
            ),
            badges.Badge(
                position: badges.BadgePosition.custom(start: 14, top: 2),
                badgeStyle: badges.BadgeStyle(badgeColor: mytheme.primary),
                child: Icon(Ionicons.notifications_outline)),
            SizedBox(
              width: 8,
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/profile');
              },
              child: Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: mytheme.outline, width: 2)),
                child: ClipOval(
                  child: Image.asset(
                    'lib/img/chat.jpg',
                    fit: BoxFit.cover,
                    height: 40,
                    width: 40,
                  ),
                ),
              ),
            )
          ],
        ),
      )
    ],
  );
}
