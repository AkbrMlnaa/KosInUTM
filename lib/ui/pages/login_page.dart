import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_description.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_navigation.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_title.dart';
import 'package:rbac_flutter/ui/widgets/custom_button.dart';
import 'package:rbac_flutter/ui/widgets/custom_input.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  Widget title() {
    return Container(
      margin: EdgeInsets.only(top: 30),
      child: Text(
        textAlign: TextAlign.center,
        "Masuk",
        style: purpleTextStyle.copyWith(fontWeight: bold, fontSize: 30),
      ),
    );
  }

  Widget description() {
    return Container(
      margin: EdgeInsets.only(top: 30),
      child: Text(
        textAlign: TextAlign.center,
        "Login dulu Kuy !",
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
                hintText: "Email",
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
                hintText: "Password",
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
              "Lupa Password?",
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
          "Masuk",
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
          "Buat Akun Baru",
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
        "Atau Lanjut dengan",
        style: purpleTextStyle.copyWith(fontSize: 12, fontWeight: semiBold),
      ),
    );
  }

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscurePass = true;
  bool obscureConPass = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: defaultMargin),
          children: [
            CustomAuthTitle(title: "Login Here"),
            CustomAuthDescription(
              description: "Welcome back you’ve\nbeen missed!",
            ),
            Container(
              margin: EdgeInsets.only(top: 30),
              child: Column(
                children: [
                  CustomInput(
                    controller: emailController,
                    textInputType: TextInputType.emailAddress,
                    hint: "Email",
                    textInputAction: TextInputAction.next,
                  ),
                  CustomInput(
                    controller: passwordController,
                    textInputType: TextInputType.visiblePassword,
                    obscure: obscurePass,
                    hint: "Password",
                    iconSuffix: true,
                    onPressed: () {
                      setState(() {
                        obscurePass = !obscurePass;
                      });
                    },
                    textInputAction: TextInputAction.next,
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            overlayColor: kTransparentColor,
                          ),
                          child: Text(
                            "Forgot Password?",
                            style: purpleTextStyle.copyWith(
                              fontWeight: semiBold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            CustomButton(
              backgroudColor: kPrimaryColor,
              foregroundColor: kWhiteColor,
              textButton: "Sign In",
              onPressed: () {
                Navigator.pushNamed(context, "/main");
              },
            ),
            CustomAuthNavigation(url: "/register", title: "Create new Account"),
            Container(
              margin: EdgeInsets.only(bottom: 10),
              alignment: Alignment.center,
              child: Text(
                "Or Continue with",
                style: purpleTextStyle.copyWith(
                  fontSize: 12,
                  fontWeight: semiBold,
                ),
              ),
            ),
            GoogleButton(
              backgroudColor: kWhiteColor,
              foregroundColor: kBlackColor,
              textButton: "Continue with Google",
            ),
          ],
        ),
      ),
    );
  }
}
