import 'package:flutter/material.dart';
import "../shared/theme.dart";


class CustomTextfield extends StatelessWidget {
  const CustomTextfield({
    required this.controller,
    required this.textInputType,
    required this.hint,
    required this.textInputAction,
    this.obscure = false,
    this.iconSuffix = false,
    this.onPressed,
    super.key});

  final TextEditingController controller;
  final TextInputType textInputType;
  final TextInputAction textInputAction;
  final String hint;
  final bool obscure;
  final bool iconSuffix;
  final VoidCallback? onPressed;


  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: textInputType,
      textInputAction: textInputAction,
      obscureText: obscure,
      decoration: InputDecoration(
        filled: true,
        fillColor: kWhiteColor,
        hintText: hint,
        hintStyle: greyTextStyle,
        suffixIcon: iconSuffix ? IconButton(
              onPressed: onPressed, 
              icon: Icon(obscure ? Icons.visibility : Icons.visibility_off),
            )
          : null,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: kWhiteColor
          ),
          borderRadius: BorderRadius.circular(textFieldRadius)
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            width: 1,
            color: kMainBlueColor
          ),
          borderRadius: BorderRadius.circular(textFieldRadius)
        )
      ),
    );
  }
}