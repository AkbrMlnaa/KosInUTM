import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_description.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_navigation.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_title.dart';
import 'package:rbac_flutter/ui/widgets/custom_button.dart';
import 'package:rbac_flutter/ui/widgets/custom_input.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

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
