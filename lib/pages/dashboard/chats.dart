import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class Chats extends StatefulWidget {
  const Chats({super.key});

  @override
  State<Chats> createState() => _ChatsState();
}

class _ChatsState extends State<Chats> {
  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.only(left: 10, right: 8, top: 8, bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Chats',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  Icon(Ionicons.search_outline),
                  SizedBox(
                    width: 10,
                  ),
                  Icon(Ionicons.pencil_outline),
                  SizedBox(
                    width: 10,
                  ),
                  Icon(Ionicons.ellipsis_vertical_outline)
                ],
              ),
            ),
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
                    border: Border.all(color: mytheme.outline, width: 1.55)),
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
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Jon Doe',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                  Row(
                    children: [
                      Icon(
                        Ionicons.checkmark_done_outline,
                        size: 15,
                      ),
                      SizedBox(
                        width: 2,
                      ),
                      Text(
                        'Hey hello, how are you doing?',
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '11:39 PM',
                style: GoogleFonts.poppins(),
              ),
              SizedBox(
                height: 5,
              ),
              Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (mytheme.brightness == Brightness.dark)
                        ? mytheme.primaryContainer
                        : mytheme.primary),
                child: Center(
                    child: Text(
                  '9',
                  style: GoogleFonts.montserrat(
                      textStyle: TextStyle(fontSize: 10, color: Colors.white)),
                )),
              )
            ],
          )
        ],
      ),
    ),
  );
}
