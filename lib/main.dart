import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:storygram/Large/homepage.dart';
import 'package:storygram/pages/dashboard/home.dart';
import 'package:storygram/pages/forgot.dart';
import 'package:storygram/pages/login.dart';
import 'package:storygram/pages/otp.dart';
import 'package:storygram/pages/register.dart';

import 'package:storygram/pages/splash.dart';
import 'package:storygram/pages/user_profile.dart';
import 'package:storygram/responsivelayout.dart';
import 'package:storygram/util/theme_provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => ThemeProvider(),
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StoryGram',
      themeMode: ThemeMode.system,
      theme: Provider.of<ThemeProvider>(context).themeData,
      debugShowCheckedModeBanner: false,
      routes: {
        '/': (context) =>
            ResponsiveLayout(MobileBody: MyHomePage(), LargeBody: LargeHome()),
        '/login': (context) =>
            ResponsiveLayout(MobileBody: LoginPage(), LargeBody: LargeHome()),
        '/register': (context) => ResponsiveLayout(
            MobileBody: RegisterPage(), LargeBody: LargeHome()),
        '/otp': (context) => OtpPage(),
        '/forgotten password': (context) => ForgotPass(),
        '/home': (context) => Dashboard(),
        '/profile': (context) => Profile(),
      },
      initialRoute: '/',
    );
  }
}
