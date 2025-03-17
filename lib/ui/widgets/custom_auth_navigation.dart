import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';

class CustomAuthNavigation extends StatelessWidget {
  final String url;
  final String title;

  const CustomAuthNavigation({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10, bottom: 40),
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () {
          Navigator.pushNamed(context, url);
        },
        style: TextButton.styleFrom(overlayColor: kTransparentColor),
        child: Text(
          title,
          style: blackTextStyle.copyWith(fontSize: 14, fontWeight: semiBold),
        ),
      ),
    );
  }
}
