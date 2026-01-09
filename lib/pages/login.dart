import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool passobs = true;
  bool? checkbox = false;

  TextEditingController passcontr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);

    return Scaffold(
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
                  'Login',
                  style:
                      GoogleFonts.poppins(textStyle: TextStyle(fontSize: 24)),
                ),
                SizedBox(
                  height: 10,
                ),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Email',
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          height: 25,
                          width: 25,
                          child: Checkbox(
                            value: checkbox,
                            onChanged: (value) {
                              setState(() {
                                checkbox = value;
                              });
                            },
                          ),
                        ),
                        Text(
                          "keep Me Logged In",
                          style: Theme.of(context).textTheme.labelMedium,
                        )
                      ],
                    ),
                    GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/forgotten password');
                        },
                        child: Text('Forgot Password'))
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
                            "Login",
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
                    Navigator.pushNamed(context, '/register');
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: GoogleFonts.poppins(),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        'Sign Up',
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
    );
  }
}
