import 'dart:ui';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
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
      return "Storygram, the ultimate platform for sharing and discovering life's Moments.";
    }
    if (_caros == 1) {
      return "capturing everyday experiences or connecting with friends and influencers.";
    }
    if (_caros == 2) {
      return 'Storygram brings your stories to life, Dive in and start creating.';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        // fit: StackFit.expand,
        alignment: Alignment.bottomCenter,
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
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
                reverse: false,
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
          GestureDetector(
            onHorizontalDragUpdate: (details) {
              if (details.primaryDelta! > 0) {
                setState(() {
                  _carouselCoontroller.previousPage();
                });
              } else if (details.primaryDelta! < 0) {
                _carouselCoontroller.nextPage();
              }
            },
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40), topRight: Radius.circular(40)),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(
                  height: MediaQuery.sizeOf(context).height * 0.4,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40)),
                    color: Colors.black.withOpacity(0.2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30, top: 30),
                        child: Row(
                          children: [
                            Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: (_caros == 0)
                                      ? ((mytheme.brightness == Brightness.dark)
                                          ? mytheme.primaryContainer
                                          : mytheme.primary)
                                      : mytheme.outline),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: (_caros == 1)
                                      ? ((mytheme.brightness == Brightness.dark)
                                          ? mytheme.primaryContainer
                                          : mytheme.primary)
                                      : mytheme.outline),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Container(
                              height: 10,
                              width: 10,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: (_caros == 2)
                                      ? ((mytheme.brightness == Brightness.dark)
                                          ? mytheme.primaryContainer
                                          : mytheme.primary)
                                      : mytheme.outline),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 28, top: 30),
                        child: Text(
                          getH(),
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(fontSize: 28),
                              color: Colors.white38),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 30, top: 10, right: 20),
                        child: Text(
                          getP(),
                          style: GoogleFonts.roboto(
                              textStyle: TextStyle(fontSize: 18),
                              color: Colors.white38),
                        ),
                      ),
                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 30, bottom: 40, right: 30),
                        child: (_caros == 2)
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.popAndPushNamed(
                                          context, '/register');
                                    },
                                    child: Container(
                                      height: 50,
                                      width: MediaQuery.sizeOf(context).width *
                                          0.8,
                                      decoration: BoxDecoration(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? mytheme.primaryContainer
                                              : mytheme.primary,
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Center(
                                        child: Text(
                                          'Get Started',
                                          style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                  color: Colors.white38)),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              )
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _carouselCoontroller.animateToPage(2,
                                            duration:
                                                Duration(milliseconds: 600),
                                            curve: Curves.easeIn);
                                      });
                                    },
                                    child: Container(
                                      height: 50,
                                      width: 90,
                                      decoration: BoxDecoration(
                                          color: Colors.black26,
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Center(
                                        child: Text(
                                          'Skip',
                                          style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                  color: Colors.white38)),
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _carouselCoontroller.nextPage();
                                      });
                                    },
                                    child: Container(
                                      height: 50,
                                      width: 90,
                                      decoration: BoxDecoration(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? mytheme.primaryContainer
                                              : mytheme.primary,
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Center(
                                        child: Text(
                                          'Next',
                                          style: GoogleFonts.roboto(
                                              textStyle: TextStyle(
                                                  color: Colors.white38)),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
