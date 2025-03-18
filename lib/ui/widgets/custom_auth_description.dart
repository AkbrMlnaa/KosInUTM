import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';

class CustomAuthDescription extends StatelessWidget {
  final String description;

  const CustomAuthDescription({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 30),
      child: Text(
        textAlign: TextAlign.center,
        description,
        style: blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 20),
      ),
    );
  }
}
