import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';

class CustomAuthTitle extends StatelessWidget {
  final String title;

  const CustomAuthTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 30),
      child: Text(
        textAlign: TextAlign.center,
        title,
        style: purpleTextStyle.copyWith(fontWeight: bold, fontSize: 30),
      ),
    );
  }
}
