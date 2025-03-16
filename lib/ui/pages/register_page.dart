import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';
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
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool obscurePass = true;
  bool obscureConPass = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Buat Akun",
              style: purpleTextStyle.copyWith(
                fontSize: 30,
                fontWeight: extraBold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            Text(
              "Buat akun sekarang untuk mencari tahu kos sekitar kampus UTM !",
              textAlign: TextAlign.center,
              style: blackTextStyle.copyWith(fontWeight: medium),
            ),
            SizedBox(height: 40),
            CustomInput(
              controller: emailController,
              textInputType: TextInputType.emailAddress,
              hint: "Email",
              textInputAction: TextInputAction.next,
            ),
            SizedBox(height: 15),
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
            SizedBox(height: 15),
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
            ),
            SizedBox(height: 35),
            CustomButton(
              backgroudColor: kPrimaryColor,
              foregroundColor: kWhiteColor,
              textButton: "Daftar",
              url: "/register",
            ),
            SizedBox(height: 15),
            CustomButton(
              backgroudColor: kWhiteColor,
              foregroundColor: kPrimaryColor,
              textButton: "Sudah Punya Akun",
              url: "/login",
            ),
            SizedBox(height: 25),
            Text(
              "Atau ",
              textAlign: TextAlign.center,
              style: purpleTextStyle.copyWith(fontWeight: regular),
            ),
            SizedBox(height: 10),
            GoogleButton(
              backgroudColor: kWhiteColor,
              foregroundColor: kBlackColor,
              textButton: "Lanjutkan dengan Google",
            ),
          ],
        ),
      ),
    );
  }
}
