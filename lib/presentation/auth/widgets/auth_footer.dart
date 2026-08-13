import 'package:flutter/material.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF00F5B5);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Text(
          'Terms of Service',
          style: TextStyle(
            color: green,
            fontSize: 9,
            decoration: TextDecoration.underline,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 12,
          ),
          child: Text(
            '•',
            style: TextStyle(
              color: green,
              fontSize: 8,
            ),
          ),
        ),
        Text(
          'Privacy policy',
          style: TextStyle(
            color: green,
            fontSize: 9,
            decoration: TextDecoration.underline,
          ),
        ),
      ],
    );
  }
}
