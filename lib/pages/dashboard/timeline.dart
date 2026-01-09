// ignore_for_file: unused_import, sort_child_properties_last, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:readmore/readmore.dart';
import 'package:badges/badges.dart' as badges;

class Timeline extends StatefulWidget {
  const Timeline({super.key});

  @override
  State<Timeline> createState() => _TimelineState();
}

class _TimelineState extends State<Timeline> {
  bool like = false;
  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: mytheme.outline, width: 2)),
                            child: ClipOval(
                              child: Image.asset(
                                'lib/img/chat.jpg',
                                fit: BoxFit.cover,
                                height: 50,
                                width: 50,
                              ),
                            ),
                          ),
                          Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: mytheme.outline),
                                child: Icon(
                                  Ionicons.add,
                                  color: Colors.white,
                                  fill: 1,
                                  size: 17,
                                ),
                              )),
                        ],
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Text(
                        'Add to Story',
                        style: GoogleFonts.poppins(
                            textStyle: TextStyle(fontSize: 12)),
                      )
                    ],
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: mytheme.outline, width: 2)),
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
                        height: 5,
                      ),
                      SizedBox(
                        width: 60,
                        child: Text(
                          'John Doe',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 12,
                                  overflow: TextOverflow.ellipsis)),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: mytheme.primary, width: 2)),
                        child: ClipOval(
                          child: Image.asset(
                            'lib/img/user5.jpg',
                            fit: BoxFit.cover,
                            height: 50,
                            width: 50,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      SizedBox(
                        width: 60,
                        child: Center(
                          child: Text(
                            'imr  rrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr Doe',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                    fontSize: 12,
                                    overflow: TextOverflow.ellipsis)),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: mytheme.outline, width: 2)),
                        child: ClipOval(
                          child: Image.asset(
                            'lib/img/user3.jpg',
                            fit: BoxFit.cover,
                            height: 50,
                            width: 50,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      SizedBox(
                        width: 60,
                        child: Text(
                          'John Fling',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 12,
                                  overflow: TextOverflow.ellipsis)),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(2),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: mytheme.outline, width: 2)),
                        child: ClipOval(
                          child: Image.asset(
                            'lib/img/user4.jpg',
                            fit: BoxFit.cover,
                            height: 50,
                            width: 50,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      SizedBox(
                        width: 60,
                        child: Text(
                          'jessica Doe',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 12,
                                  overflow: TextOverflow.ellipsis)),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),

          // timeline
          //post1
          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(1),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: mytheme.primary, width: 2)),
                          child: ClipOval(
                            child: Image.asset(
                              'lib/img/user6.jpg',
                              height: 48,
                              width: 48,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'John Doe',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600)),
                            ),
                            Row(
                              children: [
                                Text(
                                  '1Hr Ago',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: 11,
                                          color: mytheme.outline)),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Container(
                                  height: 5,
                                  width: 5,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: mytheme.outline),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Icon(
                                  Ionicons.earth_outline,
                                  color: mytheme.outline,
                                  size: 16,
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      child: Icon(
                        Ionicons.ellipsis_vertical_sharp,
                        size: 19,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                        child: ReadMoreText(
                      'This is a placeholder caption for the post. Replace this text with the actual content er caption for the post. Replace this text with the actual con you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.This is a placeholder caption for the post. Replace this text with the actual content you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.This is a placeholder caption for the post. Replace this text with the actual content you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.',
                      trimLength: 3,
                      textAlign: TextAlign.start,
                      trimMode: TrimMode.Line,
                    )),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Timelineimgs(1, screendim, [
                  'lib/img/post1.jpg',
                ]),
                Container(
                  padding: EdgeInsets.only(left: 18, bottom: 4, right: 18),
                  decoration: BoxDecoration(
                      // color: (mytheme.brightness == Brightness.dark)
                      //     ? mytheme.outline
                      //     : mytheme.outlineVariant,
                      borderRadius: BorderRadius.circular(20)),
                  height: 35,
                  width: screendim.width - 48,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            like = !like;
                          });
                        },
                        child: Row(
                          children: [
                            Icon(
                              (like) ? Ionicons.heart : Ionicons.heart_outline,
                              size: 19,
                            ),
                            SizedBox(
                              width: 2,
                            ),
                            Text(
                              '12.2M',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(fontSize: 13)),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 10, right: 10),
                        height: 5,
                        width: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: mytheme.secondary,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Ionicons.chatbubble_outline,
                            size: 19,
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          Text(
                            '12.2M',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(fontSize: 13)),
                          )
                        ],
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Icon(
                            Ionicons.paper_plane_outline,
                            size: 19,
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          Text(
                            '12.2M',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(fontSize: 13)),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),

          //post2
          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(1),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: mytheme.primary, width: 2)),
                          child: ClipOval(
                            child: Image.asset(
                              'lib/img/user4.jpg',
                              fit: BoxFit.cover,
                              height: 48,
                              width: 48,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Maddy Smith',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600)),
                            ),
                            Row(
                              children: [
                                Text(
                                  '1Hr Ago',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: 11,
                                          color: mytheme.outline)),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Container(
                                  height: 5,
                                  width: 5,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: mytheme.outline),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Icon(
                                  Ionicons.earth_outline,
                                  color: mytheme.outline,
                                  size: 16,
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      child: Icon(
                        Ionicons.ellipsis_vertical_sharp,
                        size: 19,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                        child: ReadMoreText(
                      'Thiis a placeholder caption for the post. Replace this text with the actual content er caption for the post. Replace this text with the actual con you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.This is a placeholder caption for the post. Replace this text with the actual content you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.This is a placeholder caption for the post. Replace this text with the actual content you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.',
                      trimLength: 3,
                      textAlign: TextAlign.start,
                      trimMode: TrimMode.Line,
                    )),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Timelineimgs(2, screendim, [
                  'lib/img/post2.jpg',
                  'lib/img/post3.jpg',
                ]),
                Container(
                  padding: EdgeInsets.only(left: 18, bottom: 4, right: 18),
                  decoration: BoxDecoration(
                      // color: (mytheme.brightness == Brightness.dark)
                      //     ? mytheme.outline
                      //     : mytheme.outlineVariant,
                      borderRadius: BorderRadius.circular(20)),
                  height: 35,
                  width: screendim.width - 48,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            like = !like;
                          });
                        },
                        child: Row(
                          children: [
                            Icon(
                              (like) ? Ionicons.heart : Ionicons.heart_outline,
                              size: 19,
                            ),
                            SizedBox(
                              width: 2,
                            ),
                            Text(
                              '12.2M',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(fontSize: 13)),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 10, right: 10),
                        height: 5,
                        width: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: mytheme.secondary,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Ionicons.chatbubble_outline,
                            size: 19,
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          Text(
                            '12.2M',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(fontSize: 13)),
                          )
                        ],
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Icon(
                            Ionicons.paper_plane_outline,
                            size: 19,
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          Text(
                            '12.2M',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(fontSize: 13)),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),

          //post3
          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(1),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: mytheme.primary, width: 2)),
                          child: ClipOval(
                            child: Image.asset(
                              'lib/img/user6.jpg',
                              height: 48,
                              width: 48,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Mike Doe',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600)),
                            ),
                            Row(
                              children: [
                                Text(
                                  '1 month ago',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: 11,
                                          color: mytheme.outline)),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Container(
                                  height: 5,
                                  width: 5,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: mytheme.outline),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Icon(
                                  Ionicons.earth_outline,
                                  color: mytheme.outline,
                                  size: 16,
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      child: Icon(
                        Ionicons.ellipsis_vertical_sharp,
                        size: 19,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                        child: ReadMoreText(
                      'This is a placeholder caption for the post. Replace this text with the actual content er caption for the post. Replace this text with the actual con you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.This is a placeholder caption for the post. Replace this text with the actual content you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.This is a placeholder caption for the post. Replace this text with the actual content you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.',
                      trimLength: 3,
                      textAlign: TextAlign.start,
                      trimMode: TrimMode.Line,
                    )),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Container(
                  padding: EdgeInsets.only(left: 18, bottom: 4, right: 18),
                  decoration: BoxDecoration(
                      // color: (mytheme.brightness == Brightness.dark)
                      //     ? mytheme.outline
                      //     : mytheme.outlineVariant,
                      borderRadius: BorderRadius.circular(20)),
                  height: 35,
                  width: screendim.width - 48,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            like = !like;
                          });
                        },
                        child: Row(
                          children: [
                            Icon(
                              (like) ? Ionicons.heart : Ionicons.heart_outline,
                              size: 19,
                            ),
                            SizedBox(
                              width: 2,
                            ),
                            Text(
                              '12.2M',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(fontSize: 13)),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(left: 10, right: 10),
                        height: 5,
                        width: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: mytheme.secondary,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Ionicons.chatbubble_outline,
                            size: 19,
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          Text(
                            '12.2M',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(fontSize: 13)),
                          )
                        ],
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Icon(
                            Ionicons.paper_plane_outline,
                            size: 19,
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          Text(
                            '12.2M',
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(fontSize: 13)),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),

          //post4
          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24, top: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(1),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: mytheme.primary, width: 2)),
                          child: ClipOval(
                            child: Image.asset(
                              'lib/img/user6.jpg',
                              height: 48,
                              width: 48,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'lAst Doe',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600)),
                            ),
                            Row(
                              children: [
                                Text(
                                  '1 month ago',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: 11,
                                          color: mytheme.outline)),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Container(
                                  height: 5,
                                  width: 5,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: mytheme.outline),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Icon(
                                  Ionicons.earth_outline,
                                  color: mytheme.outline,
                                  size: 16,
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      child: Icon(
                        Ionicons.ellipsis_vertical_sharp,
                        size: 19,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                        child: ReadMoreText(
                      'This is a placeholder caption for the post. Replace this text with the actual content er caption for the post. Replace this text with the actual con you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.This is a placeholder caption for the post. Replace this text with the actual content you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.This is a placeholder caption for the post. Replace this text with the actual content you want to display.his is a placeholder caption for the post. Replace this text with the actual content you want to display.',
                      trimLength: 3,
                      textAlign: TextAlign.start,
                      trimMode: TrimMode.Line,
                    )),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                Timelineimgs(3, screendim, [
                  'lib/img/post2.jpg',
                  'lib/img/post3.jpg',
                  'lib/img/post4.jpg'
                ])
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget Mywid() {
  return Container(
    color: Colors.amber,
    child: GridView.count(
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20)),
          child: Image.asset(
            width: 50,
            height: 20,
            'lib/img/post5.jpg',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.only(topRight: Radius.circular(20)),
          child: Image.asset(
            width: double.infinity,
            height: 20,
            'lib/img/post3.jpg',
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20)),
          child: Image.asset(
            width: double.infinity,
            height: 20,
            'lib/img/post1.jpg',
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(
          height: 350,
          child: Stack(
            children: [
              ClipRRect(
                borderRadius:
                    BorderRadius.only(bottomRight: Radius.circular(20)),
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                      Color.fromARGB(158, 0, 0, 0), BlendMode.darken),
                  child: Image.asset(
                    width: double.infinity,
                    height: double.infinity,
                    'lib/img/post4.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Center(
                child: Container(
                  height: 50,
                  width: 100,
                  child: Center(
                      child: Text(
                    '10+',
                    style:
                        GoogleFonts.poppins(textStyle: TextStyle(fontSize: 20)),
                  )),
                ),
              )
            ],
          ),
        )
      ],
    ),
  );
}

Widget Timelineimgs(num, screendim, [imgs]) {
  double h = 230;
  if (num == 1) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          child: Image.asset(
            width: (screendim.width - 48),
            height: h,
            imgs[0],
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  } else if (num == 2) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          child: Image.asset(
            width: (screendim.width - 55) / 2,
            height: h,
            imgs[0],
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(
          width: 7,
        ),
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          child: Image.asset(
            width: (screendim.width - 55) / 2,
            height: h,
            imgs[1],
            fit: BoxFit.cover,
          ),
        )
      ],
    );
  } else {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          child: Image.asset(
            width: (screendim.width - 55) / 2,
            height: h,
            imgs[0],
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(
          width: 7,
        ),
        Stack(alignment: AlignmentDirectional.center, children: [
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                  Color.fromARGB(158, 0, 0, 0), BlendMode.darken),
              child: Image.asset(
                width: (screendim.width - 55) / 2,
                height: h,
                imgs[1],
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: Text(
              '2+',
              style: GoogleFonts.poppins(
                  textStyle: TextStyle(fontSize: 20, color: Colors.white)),
            ),
          )
        ])
      ],
    );
  }
}
