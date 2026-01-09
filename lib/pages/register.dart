import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool passobs = true;
  bool conpassobs = true;
  bool? checkbox = false;
  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);
    final isDark = mytheme.brightness == Brightness.dark;
    final systemui = SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemui,
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 60, left: 30, right: 30),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: SizedBox(
              height: screendim.height,
              width: screendim.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'lib/img/logotxt.png',
                    fit: BoxFit.cover,
                    height: 200,
                    width: 200,
                  ),
                  Text(
                    'Sign Up',
                    style:
                        GoogleFonts.poppins(textStyle: TextStyle(fontSize: 24)),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Full Name',
                      labelStyle: GoogleFonts.poppins(),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: GoogleFonts.poppins(),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TextFormField(
                    obscureText: passobs,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              passobs = !passobs;
                            });
                          },
                          child: (passobs)
                              ? Icon(Ionicons.eye_outline)
                              : Icon(Ionicons.eye_off_outline)),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TextFormField(
                    obscureText: conpassobs,
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              conpassobs = !conpassobs;
                            });
                          },
                          child: (conpassobs)
                              ? Icon(Ionicons.eye_outline)
                              : Icon(Ionicons.eye_off_outline)),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: checkbox,
                        onChanged: (value) {
                          setState(() {
                            checkbox = value;
                          });
                        },
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.6,
                          child: Text(
                            "I agree to StoryGram's terms and conditions",
                            style: GoogleFonts.poppins(),
                          ))
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/otp');
                    },
                    child: Center(
                      child: Material(
                        elevation: 8,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                            height: 50,
                            width: screendim.width * 0.8,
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
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: 2,
                        width: screendim.width * 0.3,
                        color: mytheme.outline,
                      ),
                      Text('Or'),
                      Container(
                        height: 2,
                        width: screendim.width * 0.3,
                        color: mytheme.outline,
                      )
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/login');
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style: GoogleFonts.poppins(),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          'Login',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: mytheme.primary,
                                  fontWeight: FontWeight.bold)),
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
    );
  }
}
