import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';

class CustomButton extends StatelessWidget {
  final double width;
  final Color backgroudColor;
  final Color? textStyle;
  final String textButton;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    this.backgroudColor = kPrimaryColor,
    required this.textButton,
    required this.onPressed,
    this.width = double.infinity,
    this.textStyle = kWhiteColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 50,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: backgroudColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(defaultRadius),
          ),
        ),
        child: Text(
          textButton,
          style: TextStyle(
            color: textStyle,
            fontFamily: "Poppins",
            fontSize: 18,
            fontWeight: medium,
          ),
        ),
      ),
    );
  }
}

class GoogleButton extends StatelessWidget {
  const GoogleButton({
    super.key,
    this.backgroudColor = kWhiteColor,
    this.foregroundColor = kBlackColor,
    required this.textButton,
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
