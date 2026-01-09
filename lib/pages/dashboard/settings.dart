import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:storygram/util/theme_provider.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  ThemeMode _themeMode = ThemeMode.light;
  late bool _isSwitched;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Safely access the theme here
    _isSwitched = Theme.of(context).colorScheme.brightness == Brightness.dark;
  }

  void _toggleSwitch(bool value) {
    setState(() {
      _isSwitched = value;
      Provider.of<ThemeProvider>(context, listen: false).toggleTheme();
    });
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);
    bool appmode = (mytheme.brightness == Brightness.dark) ? true : false;

    return Scaffold(
      appBar: AppBar(
        title: Center(
            child: Text(
          'Settings',
          style: GoogleFonts.poppins(),
        )),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: ClipOval(
                  child: Image.asset(
                'lib/img/user3.jpg',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              )),
            ),
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10, bottom: 5),
                    child: Text(
                      'Account',
                      style: GoogleFonts.poppins(),
                    ),
                  ),
                  Material(
                    elevation: 12,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                        padding: EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: mytheme.surfaceContainer,
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(bottom: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? Color.fromARGB(255, 99, 97, 97)
                                              : Color.fromARGB(255, 146, 146,
                                                  146), // Underline color
                                          width: 1.0, // Underline thickness
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Account Name',
                                          style: GoogleFonts.poppins(),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'John Doe',
                                              style: GoogleFonts.poppins(),
                                            ),
                                            Icon(Ionicons
                                                .chevron_forward_outline),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(bottom: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? Color.fromARGB(255, 99, 97, 97)
                                              : Color.fromARGB(255, 146, 146,
                                                  146), // Underline color
                                          width: 1.0, // Underline thickness
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Email',
                                          style: GoogleFonts.poppins(),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'Johndoe@mail.com',
                                              style: GoogleFonts.poppins(),
                                            ),
                                            Icon(Ionicons
                                                .chevron_forward_outline),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(bottom: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? Color.fromARGB(255, 99, 97, 97)
                                              : Color.fromARGB(255, 146, 146,
                                                  146), // Underline color
                                          width: 1.0, // Underline thickness
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Phone Number',
                                          style: GoogleFonts.poppins(),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              '',
                                              style: GoogleFonts.poppins(),
                                            ),
                                            Icon(Ionicons
                                                .chevron_forward_outline),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(bottom: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? Color.fromARGB(255, 99, 97, 97)
                                              : Color.fromARGB(255, 146, 146,
                                                  146), // Underline color
                                          width: 1.0, // Underline thickness
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Password & Security',
                                          style: GoogleFonts.poppins(),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              '',
                                              style: GoogleFonts.poppins(),
                                            ),
                                            Icon(Ionicons
                                                .chevron_forward_outline),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        )),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 10, bottom: 5),
                    child: Text(
                      'Prefrences',
                      style: GoogleFonts.poppins(),
                    ),
                  ),
                  Material(
                    elevation: 12,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                        padding: EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: mytheme.surfaceContainer,
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(bottom: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? Color.fromARGB(255, 99, 97, 97)
                                              : Color.fromARGB(255, 146, 146,
                                                  146), // Underline color
                                          width: 1.0, // Underline thickness
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'App Mode',
                                          style: GoogleFonts.poppins(),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              (appmode)
                                                  ? 'Dark Mode'
                                                  : 'Light Mode',
                                              style: GoogleFonts.poppins(),
                                            ),
                                            Switch.adaptive(
                                                value: _isSwitched,
                                                onChanged: _toggleSwitch)
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(bottom: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? Color.fromARGB(255, 99, 97, 97)
                                              : Color.fromARGB(255, 146, 146,
                                                  146), // Underline color
                                          width: 1.0, // Underline thickness
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Email',
                                          style: GoogleFonts.poppins(),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'Johndoe@mail.com',
                                              style: GoogleFonts.poppins(),
                                            ),
                                            Icon(Ionicons
                                                .chevron_forward_outline),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(bottom: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? Color.fromARGB(255, 99, 97, 97)
                                              : Color.fromARGB(255, 146, 146,
                                                  146), // Underline color
                                          width: 1.0, // Underline thickness
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Phone Number',
                                          style: GoogleFonts.poppins(),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              '',
                                              style: GoogleFonts.poppins(),
                                            ),
                                            Icon(Ionicons
                                                .chevron_forward_outline),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 10, top: 10),
                              child: Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.only(bottom: 8),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: (mytheme.brightness ==
                                                  Brightness.dark)
                                              ? Color.fromARGB(255, 99, 97, 97)
                                              : Color.fromARGB(255, 146, 146,
                                                  146), // Underline color
                                          width: 1.0, // Underline thickness
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Password & Security',
                                          style: GoogleFonts.poppins(),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              '',
                                              style: GoogleFonts.poppins(),
                                            ),
                                            Icon(Ionicons
                                                .chevron_forward_outline),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        )),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
