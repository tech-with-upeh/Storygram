import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:carousel_slider/carousel_slider.dart';

class LargeHome extends StatefulWidget {
  final bool login;
  final bool reg;
  const LargeHome({super.key, this.login = false, this.reg = true});

  @override
  State<LargeHome> createState() => _LargeHomeState();
}

class _LargeHomeState extends State<LargeHome> {
  bool passobs = true;
  bool? checkbox = false;

  TextEditingController passcontr = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(AssetImage('lib/img/chat.jpg'), context);
    precacheImage(AssetImage('lib/img/connect.jpg'), context);
    precacheImage(AssetImage('lib/img/pic.jpg'), context);
  }

  int _caros = 0;

  CarouselSliderController _carouselCoontroller = CarouselSliderController();

  String getH() {
    if (_caros == 0) {
      return 'Welcome!';
    }
    if (_caros == 1) {
      return 'Connect With People.';
    }
    if (_caros == 2) {
      return 'Share Stunning pictures and videos.';
    }
    return '';
  }

  String getP() {
    if (_caros == 0) {
      return "Share your moments on StoryGram.";
    }
    if (_caros == 1) {
      return "Discover new stories every day.";
    }
    if (_caros == 2) {
      return 'Connect with friends and family.';
    }
    return '';
  }

  void passobsfunc() {
    setState(() {
      passobs = !passobs;
    });
  }

  void checkboxfunc(value) {
    setState(() {
      checkbox = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);

    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            height: screendim.height,
            width: screendim.width / 2,
            child: Stack(children: [
              SizedBox(
                height: screendim.height,
                width: screendim.width / 2,
                child: CarouselSlider(
                  items: [
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 5),
                      color: Colors.black,
                      child: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.5), BlendMode.darken),
                        child: Image.asset(
                          'lib/img/chat.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      margin: EdgeInsets.symmetric(horizontal: 5),
                      color: Colors.black,
                      child: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.5), BlendMode.darken),
                        child: Image.asset(
                          'lib/img/connect.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      // margin: EdgeInsets.symmetric(horizontal: 5),
                      color: Colors.black,
                      child: Opacity(
                        opacity: 0.8,
                        child: Image.asset(
                          'lib/img/pic.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                  options: CarouselOptions(
                    height: double.infinity,
                    viewportFraction: 1,
                    reverse: true,
                    autoPlay: true,
                    enableInfiniteScroll: false,
                    onPageChanged: (index, reason) {
                      setState(() {
                        _caros = index;
                      });
                    },
                  ),
                  carouselController: _carouselCoontroller,
                ),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  height: screendim.height / 4,
                  width: screendim.width / 2,
                  color: Colors.black.withOpacity(0.3),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: Text(
                            getP(),
                            style: GoogleFonts.lato(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                              onPressed: () {
                                _carouselCoontroller.previousPage();
                              },
                              icon: Icon(
                                Ionicons.caret_back,
                                color: Colors.white,
                              )),
                          Row(
                            children: [
                              Container(
                                height: 10,
                                width: (_caros == 0) ? 25 : 15,
                                decoration: BoxDecoration(
                                    shape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.circular(3),
                                    color: (_caros == 0)
                                        ? ((mytheme.brightness ==
                                                Brightness.dark)
                                            ? mytheme.primaryContainer
                                            : mytheme.primary)
                                        : mytheme.outline),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Container(
                                height: 10,
                                width: (_caros == 1) ? 25 : 15,
                                decoration: BoxDecoration(
                                    shape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.circular(3),
                                    color: (_caros == 1)
                                        ? ((mytheme.brightness ==
                                                Brightness.dark)
                                            ? mytheme.primaryContainer
                                            : mytheme.primary)
                                        : mytheme.outline),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Container(
                                height: 10,
                                width: (_caros == 2) ? 25 : 15,
                                decoration: BoxDecoration(
                                    shape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.circular(3),
                                    color: (_caros == 2)
                                        ? ((mytheme.brightness ==
                                                Brightness.dark)
                                            ? mytheme.primaryContainer
                                            : mytheme.primary)
                                        : mytheme.outline),
                              )
                            ],
                          ),
                          IconButton(
                              onPressed: () {
                                _carouselCoontroller.nextPage();
                              },
                              icon: Icon(
                                Ionicons.caret_forward,
                                color: Colors.white,
                              )),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ]),
          ),
          Login(context, screendim, mytheme, checkbox, passobs, passobsfunc,
              checkboxfunc)
          // Container(
          //   color: (mytheme.brightness == Brightness.dark)
          //       ? Colors.red
          //       : mytheme.primary,
          //   height: screendim.height,
          //   width: screendim.width / 2,
          // )
        ],
      ),
    );
  }
}

Widget Register(
    context, screendim, mytheme, checkbox, passobs, passobsfunc, checkboxfunc) {
  return SizedBox(
    height: screendim.height,
    width: screendim.width / 2.3,
    child: Padding(
      padding: EdgeInsets.only(left: (screendim.width / 2) * 0.09, right: 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Create An Account',
              style: GoogleFonts.poppins(
                  fontSize: screendim.width * 0.03,
                  fontWeight: FontWeight.bold,
                  color: mytheme.primary)),
          Row(
            children: [
              Text('Already have an account?,', style: GoogleFonts.lato()),
              SizedBox(
                width: 5,
              ),
              Text('Sign In',
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold, color: mytheme.primary)),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          SizedBox(
            height: 50,
            width: screendim.width / 2,
            child: Row(
              children: [
                SizedBox(
                  width: screendim.width / 6,
                  child: TextField(
                    decoration: InputDecoration(
                        hintText: 'Firstname',
                        hintStyle: GoogleFonts.lato(),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8))),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                SizedBox(
                  width: (screendim.width / 6),
                  child: TextField(
                    decoration: InputDecoration(
                        hintText: 'Lastname',
                        hintStyle: GoogleFonts.lato(),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8))),
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            height: 15,
          ),
          SizedBox(
            height: 50,
            width: (screendim.width / 3) + 10,
            child: TextField(
              decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: GoogleFonts.lato(),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8))),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          SizedBox(
            height: 50,
            width: (screendim.width / 3) + 10,
            child: TextField(
              obscureText: passobs,
              decoration: InputDecoration(
                hintText: 'Password',
                hintStyle: GoogleFonts.lato(),
                suffixIcon: GestureDetector(
                    onTap: () {
                      passobsfunc();
                    },
                    child: (passobs)
                        ? Icon(Ionicons.eye_outline)
                        : Icon(Ionicons.eye_off_outline)),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
          SizedBox(
            width: screendim.width / 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Checkbox(
                  value: checkbox,
                  onChanged: (value) {
                    checkboxfunc(value);
                  },
                ),
                SizedBox(
                  width: 1,
                ),
                Text(
                  "I agree to StoryGram's terms and conditions",
                  style: GoogleFonts.lato(fontSize: 10),
                )
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/otp');
            },
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                  height: 50,
                  width:
                      (screendim.width > 768) ? 300 : screendim.width / 3 + 10,
                  decoration: BoxDecoration(
                      color: (mytheme.brightness == Brightness.light)
                          ? mytheme.primary
                          : mytheme.primaryContainer,
                      borderRadius: BorderRadius.circular(8)),
                  child: Center(
                      child: Text(
                    "Sign Up",
                    style: GoogleFonts.poppins(),
                  ))),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget Login(
    context, screendim, mytheme, checkbox, passobs, passobsfunc, checkboxfunc) {
  return SizedBox(
    height: screendim.height,
    width: screendim.width / 2.3,
    child: Padding(
      padding: EdgeInsets.only(left: (screendim.width / 2) * 0.09, right: 0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Login',
              style: GoogleFonts.poppins(
                  fontSize: screendim.width * 0.03,
                  fontWeight: FontWeight.bold,
                  color: mytheme.primary)),
          Row(
            children: [
              Text('Dont have an account?,', style: GoogleFonts.lato()),
              SizedBox(
                width: 5,
              ),
              Text('Sign Up',
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold, color: mytheme.primary)),
            ],
          ),
          SizedBox(
            height: 15,
          ),
          SizedBox(
            height: 50,
            width: (screendim.width / 3) + 10,
            child: TextField(
              decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: GoogleFonts.lato(),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8))),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          SizedBox(
            height: 50,
            width: (screendim.width / 3) + 10,
            child: TextField(
              obscureText: passobs,
              decoration: InputDecoration(
                hintText: 'Password',
                hintStyle: GoogleFonts.lato(),
                suffixIcon: GestureDetector(
                    onTap: () {
                      passobsfunc();
                    },
                    child: (passobs)
                        ? Icon(Ionicons.eye_outline)
                        : Icon(Ionicons.eye_off_outline)),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          SizedBox(
            width: screendim.width / 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: checkbox,
                        onChanged: (value) {
                          checkboxfunc(value);
                        },
                      ),
                      Text(
                        "Keep Me Logged In",
                        style: GoogleFonts.lato(
                            fontSize: (screendim.width < 768) ? 11 : null),
                      )
                    ],
                  ),
                ),
                Text("Forgot Password",
                    style: GoogleFonts.lato(
                        fontSize: (screendim.width < 768) ? 11 : null))
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Align(
            alignment: (screendim.width > 900)
                ? Alignment.center
                : Alignment.centerLeft,
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/otp');
              },
              child: Material(
                elevation: 8,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                    height: 50,
                    width: (screendim.width > 900)
                        ? 200
                        : screendim.width / 3 + 10,
                    decoration: BoxDecoration(
                        color: (mytheme.brightness == Brightness.light)
                            ? mytheme.primary
                            : mytheme.primaryContainer,
                        borderRadius: BorderRadius.circular(8)),
                    child: Center(
                        child: Text(
                      "Sign Up",
                      style: GoogleFonts.lato(
                          fontSize: 20, fontWeight: FontWeight.w700),
                    ))),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
