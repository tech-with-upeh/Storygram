import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class ForgotPass extends StatefulWidget {
  const ForgotPass({super.key});

  @override
  State<ForgotPass> createState() => _ForgotPassState();
}

class _ForgotPassState extends State<ForgotPass> {
  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50, left: 30),
            child: Row(
              children: [
                GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Ionicons.arrow_back_outline)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 30, right: 20, top: 50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Forgot Password?',
                  style:
                      GoogleFonts.poppins(textStyle: TextStyle(fontSize: 23)),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                    'Enter your Email, we will send you a link to reset your password'),
                SizedBox(
                  height: 7,
                ),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: Material(
                    elevation: 8,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                        height: 50,
                        width: screendim.width * 0.7,
                        decoration: BoxDecoration(
                            color: (mytheme.brightness == Brightness.light)
                                ? mytheme.primary
                                : mytheme.primaryContainer,
                            borderRadius: BorderRadius.circular(10)),
                        child: Center(
                            child: Text(
                          "Login",
                          style: GoogleFonts.poppins(
                              textStyle:
                                  TextStyle(fontSize: 18, letterSpacing: 2)),
                        ))),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
