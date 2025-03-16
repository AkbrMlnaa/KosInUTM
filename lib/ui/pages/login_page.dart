import 'package:flutter/material.dart';
import '../../shared/theme.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  Widget title() {
    return Container(
      margin: EdgeInsets.only(top: 30),
      child: Text(
        textAlign: TextAlign.center,
        "Login Here",
        style: purpleTextStyle.copyWith(fontWeight: bold, fontSize: 30),
      ),
    );
  }

  Widget description() {
    return Container(
      margin: EdgeInsets.only(top: 30),
      child: Text(
        textAlign: TextAlign.center,
        "Welcome back you’ve\nbeen missed!",
        style: blackTextStyle.copyWith(fontWeight: semiBold, fontSize: 20),
      ),
    );
  }

  Widget inputSection() {
    Widget emailInput() {
      return Container(
        margin: EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              cursorColor: kBlackColor,
              decoration: InputDecoration(
                hintText: "Enter your email address",
                filled: true,
                fillColor: Color(0xFFF1F4FF),
                border: InputBorder.none,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: kPrimaryColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.transparent),
                ),
              ),
            ),
          ],
        ),
      );
    }

    Widget passwordInput() {
      return Container(
        margin: EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              obscureText: true,
              cursorColor: kBlackColor,
              decoration: InputDecoration(
                hintText: "Enter your passwors",
                filled: true,
                fillColor: Color(0xFFF1F4FF),
                border: InputBorder.none,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: kPrimaryColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.transparent),
                ),
              ),
            ),
          ],
        ),
      );
    }

    Widget forgotPassword() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(overlayColor: kTransparentColor),
            child: Text(
              "Forgot Password?",
              style: purpleTextStyle.copyWith(
                fontWeight: semiBold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      );
    }

    return Container(
      margin: EdgeInsets.only(top: 30),
      child: Column(
        children: [emailInput(), passwordInput(), forgotPassword()],
      ),
    );
  }

  Widget submitButton() {
    return Container(
      width: double.infinity,
      height: 50,
      margin: EdgeInsets.symmetric(vertical: 15),
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(
          backgroundColor: kPrimaryColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          "Sign In",
          style: whiteTextStyle.copyWith(fontSize: 18, fontWeight: medium),
        ),
      ),
    );
  }

  Widget description2(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10, bottom: 40),
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () {
          Navigator.pushNamed(context, "/register");
        },
        style: TextButton.styleFrom(overlayColor: kTransparentColor),
        child: Text(
          "Create new Account",
          style: blackTextStyle.copyWith(fontSize: 14, fontWeight: semiBold),
        ),
      ),
    );
  }

  Widget title2() {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      alignment: Alignment.center,
      child: Text(
        "Or Continue with",
        style: purpleTextStyle.copyWith(fontSize: 12, fontWeight: semiBold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 30),
          children: [
            title(),
            description(),
            inputSection(),
            submitButton(),
            description2(context),
            title2(),
          ],
        ),
      ),
    );
  }
}
