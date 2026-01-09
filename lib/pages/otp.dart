import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  FocusNode FN1 = FocusNode();
  FocusNode FN2 = FocusNode();

  @override
  void initState() {
    super.initState();
    FN1 = FocusNode();
    FN2 = FocusNode();
  }

  @override
  void dispose() {
    super.dispose();
    FN1.dispose();
    FN2.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ColorScheme mytheme = Theme.of(context).colorScheme;
    Size screendim = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Ionicons.arrow_back_sharp)),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          height: screendim.height * 0.8,
          width: screendim.width,
          child: Padding(
            padding: const EdgeInsets.only(left: 15, right: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Enter Code',
                  style:
                      GoogleFonts.poppins(textStyle: TextStyle(fontSize: 30)),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  'Enter the 6 digit code set to test@test.com',
                  style: GoogleFonts.poppins(),
                ),
                SizedBox(
                  height: 30,
                ),
                Form(
                    child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 55,
                      width: 50,
                      child: TextFormField(
                        focusNode: FN1,
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                        },
                        style: Theme.of(context).textTheme.headlineSmall,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        decoration: InputDecoration(
                            hintText: '-',
                            hintStyle: TextStyle(color: mytheme.outline),
                            fillColor: mytheme.surface,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primaryContainer, width: 1),
                                borderRadius: BorderRadius.circular(8)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primary, width: 2),
                                borderRadius: BorderRadius.circular(8))),
                      ),
                    ),
                    SizedBox(
                      height: 55,
                      width: 50,
                      child: TextFormField(
                        focusNode: FN2,
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.length == 0) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        style: Theme.of(context).textTheme.headlineSmall,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        decoration: InputDecoration(
                            hintText: '-',
                            hintStyle: TextStyle(color: mytheme.outline),
                            fillColor: mytheme.surface,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primaryContainer, width: 1),
                                borderRadius: BorderRadius.circular(8)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primary, width: 2),
                                borderRadius: BorderRadius.circular(8))),
                      ),
                    ),
                    SizedBox(
                      height: 55,
                      width: 50,
                      child: TextFormField(
                        textInputAction: TextInputAction.next,
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.length == 0) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        style: Theme.of(context).textTheme.headlineSmall,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        decoration: InputDecoration(
                            hintText: '-',
                            hintStyle: TextStyle(color: mytheme.outline),
                            fillColor: mytheme.surface,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primaryContainer, width: 1),
                                borderRadius: BorderRadius.circular(8)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primary, width: 2),
                                borderRadius: BorderRadius.circular(8))),
                      ),
                    ),
                    SizedBox(
                      height: 55,
                      width: 50,
                      child: TextFormField(
                        onChanged: (value) {
                          if (value.length == 1) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.length == 0) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        style: Theme.of(context).textTheme.headlineSmall,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        decoration: InputDecoration(
                            hintText: '-',
                            hintStyle: TextStyle(color: mytheme.outline),
                            fillColor: mytheme.surface,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primaryContainer, width: 1),
                                borderRadius: BorderRadius.circular(8)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primary, width: 2),
                                borderRadius: BorderRadius.circular(8))),
                      ),
                    ),
                    SizedBox(
                      height: 55,
                      width: 50,
                      child: TextFormField(
                        onChanged: (value) {
                          if (value.length == 0) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        style: Theme.of(context).textTheme.headlineSmall,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(1),
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        decoration: InputDecoration(
                            hintText: '-',
                            hintStyle: TextStyle(color: mytheme.outline),
                            fillColor: mytheme.surface,
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primaryContainer, width: 1),
                                borderRadius: BorderRadius.circular(8)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mytheme.primary, width: 2),
                                borderRadius: BorderRadius.circular(8))),
                      ),
                    ),
                  ],
                )),
                SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(
                        context, '/home', (Route<dynamic> route) => false);
                  },
                  child: Center(
                    child: Container(
                      height: 50,
                      width: screendim.width * 0.7,
                      decoration: BoxDecoration(
                          color: (mytheme.brightness == Brightness.light)
                              ? mytheme.primary
                              : mytheme.primaryContainer,
                          borderRadius: BorderRadius.circular(15)),
                      child: Center(
                        child: Text(
                          'Continue',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(fontSize: 16)),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
