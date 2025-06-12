import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';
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
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscurePass = true;
  bool obscureConPass = true;

  @override
  Widget build(BuildContext context) {
    Widget submitButton() {
      return BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              "/main",
              (route) => false,
            );
          } else if (state is AuthFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(backgroundColor: kRedColor, content: Text(state.error)),
            );
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return Center(child: CircularProgressIndicator());
          }

          return CustomButton(
            textButton: "Login",
            onPressed: () {
              context.read<AuthCubit>().signIn(
                email: emailController.text,
                password: passwordController.text,
              );
            },
          );
        },
      );
    }
 
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: defaultMargin),
          children: [
            CustomAuthTitle(title: "Akbar suka TT"),
            CustomAuthDescription(
              description: "Welcome back you’ve\nbeen missed!",
            ),
            Container(
              margin: EdgeInsets.only(top: 30),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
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
                        return null;
                      },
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
            ),
            submitButton(),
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
            GoogleButton(textButton: "Continue with Google"),
          ],
        ),
      ),
    );
  }
}
