import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_description.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_navigation.dart';
import 'package:rbac_flutter/ui/widgets/custom_auth_title.dart';
import 'package:rbac_flutter/ui/widgets/custom_button.dart';
import 'package:rbac_flutter/ui/widgets/custom_input.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: RegisterPage()));
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool obscurePass = true;
  bool obscureConPass = true;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Form submitted successfully!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: defaultMargin),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomAuthTitle(title: "Create Account"),
                  CustomAuthDescription(
                    description:
                        "Create an account so you can\nexplore all the existing jobs",
                  ),
                  SizedBox(height: 40),
                  CustomInput(
                    controller: emailController,
                    textInputType: TextInputType.emailAddress,
                    hint: "Email",
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email cannot be empty";
                      }
                      if (!RegExp(
                        r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                      ).hasMatch(value)) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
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
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Password cannot be empty";
                      }
                      if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      }
                      return null;
                    },
                  ),
                  CustomInput(
                    controller: confirmPasswordController,
                    textInputType: TextInputType.visiblePassword,
                    hint: "Confirm Password",
                    obscure: obscureConPass,
                    iconSuffix: true,
                    onPressed: () {
                      setState(() {
                        obscureConPass = !obscureConPass;
                      });
                    },
                    textInputAction: TextInputAction.done,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Confirm Password cannot be empty";
                      }
                      if (value != passwordController.text) {
                        return "Password does not match";
                      }
                      return null;
                    },
                  ),
                  CustomButton(
                    backgroudColor: kPrimaryColor,
                    foregroundColor: kWhiteColor,
                    textButton: "Sign Up",
                    onPressed: _submitForm,
                  ),
                  CustomAuthNavigation(
                    url: "/login",
                    title: "Already have an account",
                  ),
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
                  SizedBox(height: 10),
                  GoogleButton(
                    backgroudColor: kWhiteColor,
                    foregroundColor: kBlackColor,
                    textButton: "Google",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
