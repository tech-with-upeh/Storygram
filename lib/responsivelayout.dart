import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget MobileBody;
  final Widget LargeBody;

  const ResponsiveLayout({required this.MobileBody, required this.LargeBody});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      if (constraints.maxWidth < 600) {
        return MobileBody;
      } else {
        return LargeBody;
      }
    });
  }
}
