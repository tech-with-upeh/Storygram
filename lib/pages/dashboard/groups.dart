import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class Groups extends StatefulWidget {
  const Groups({super.key});

  @override
  State<Groups> createState() => _GroupsState();
}

class _GroupsState extends State<Groups> {
  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            'Friends And Groups',
            style: GoogleFonts.poppins(),
          ),
          actions: [
            IconButton(
              icon: Icon(Ionicons.settings_outline),
              onPressed: () {},
            ),
          ]),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                physics: AlwaysScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Chatsquare(mytheme);
                }),
          )
        ],
      ),
    );
  }
}

Widget Chatsquare(mytheme) {
  return Container(
    height: 75,
    width: 75,
    margin: EdgeInsets.only(bottom: 2),
    decoration: BoxDecoration(),
    child: Padding(
      padding: const EdgeInsets.only(left: 10, right: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(2),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: mytheme.outline, width: 2)),
                child: ClipOval(
                  child: Image.asset(
                    'lib/img/user6.jpg',
                    fit: BoxFit.cover,
                    height: 50,
                    width: 50,
                  ),
                ),
              ),
              SizedBox(
                width: 5,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'John Doe',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                  Row(
                    children: [
                      Text(
                        'Added: ',
                        style: TextStyle(fontSize: 11, color: mytheme.primary),
                      ),
                      Text(
                        '2 months Ago',
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                  onPressed: () {}, icon: Icon(Ionicons.chevron_down_outline))
            ],
          )
        ],
      ),
    ),
  );
}
