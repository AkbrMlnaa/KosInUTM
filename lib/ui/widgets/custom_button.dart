import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.backgroudColor,
    required this.foregroundColor,
    required this.textButton,
    required this.url,
  });

  final Color backgroudColor;
  final Color foregroundColor;
  final String textButton;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      // margin: EdgeInsets.symmetric(vertical: 15),
      child: TextButton(
        onPressed: () {
          Navigator.pushNamed(context, url);
        },
        style: TextButton.styleFrom(
          backgroundColor: backgroudColor,
          foregroundColor: foregroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(defaultRadius),
          ),
        ),
        child: Text(
          textButton,
          style: whiteTextStyle.copyWith(fontSize: 18, fontWeight: medium),
        ),
      ),
    );
  }
}

class GoogleButton extends StatelessWidget {
  const GoogleButton({
    required this.backgroudColor,
    required this.foregroundColor,
    required this.textButton,
    super.key,
  });

  final Color backgroudColor;
  final Color foregroundColor;
  final String textButton;

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 20),
          backgroundColor: backgroudColor,
          foregroundColor: foregroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(defaultRadius),
          ),
        ),
        onPressed: () {},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/Google.png", height: 25),
            SizedBox(width: 10),
            Text(textButton, style: blackTextStyle),
          ],
        ),
      ),
    );
  }
}
