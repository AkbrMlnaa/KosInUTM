import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.backgroudColor,
    required this.foregroundColor,
    required this.textButton,
    super.key});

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
            borderRadius: BorderRadius.circular(textFieldRadius),
          )
        ),
        onPressed: () {},
         child: Text(textButton)),
    );
  }
}

class GoogleButton extends StatelessWidget {
  const GoogleButton({
    required this.backgroudColor,
    required this.foregroundColor,
    required this.textButton,
    super.key});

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
            borderRadius: BorderRadius.circular(textFieldRadius),
          )
        ),
        onPressed: () {},
         child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/Google.png",height: 25),
            SizedBox(width: 10),
            Text(textButton,
              style: blackTextStyle,)
          ],
         )
    ));


  }
}