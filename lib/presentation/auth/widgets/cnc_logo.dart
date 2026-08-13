import 'package:flutter/material.dart';

class CncLogo extends StatelessWidget {
  const CncLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/cnc.png',
      width: 98,
      height: 32,
      fit: BoxFit.contain,
      alignment: Alignment.centerLeft,
    );
  }
}
