import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:rbac_flutter/ui/widgets/custom_button.dart';
import '../../shared/theme.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Container(
            //   width: 300,
            //   height: 300,
            //   margin: EdgeInsets.only(bottom: 15),
            //   decoration: BoxDecoration(
            //     image: DecorationImage(
            //       image: Image.asset("assets/image_get_started.png").image,
            //     ),
            //   ),
            // ),
            Lottie.asset("assets/lottie/get-started.json", height: 350),
            Text(
              "UTM HOUSE",
              style: purpleTextStyle.copyWith(fontSize: 32, fontWeight: bold),
            ),
            SizedBox(height: 10),
            Text(
              "Lagi Cari kost di sekitar UTM ?\n UTM House Solusinya!",
              style: blackTextStyle.copyWith(fontSize: 16, fontWeight: light),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 88),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  width: 160,
                  textButton: "Login",
                  onPressed: () {
                    Navigator.pushNamed(context, "/login");
                  },
                ),
                SizedBox(width: 20),
                CustomButton(
                  width: 160,
                  textButton: "Register",
                  backgroudColor: kTransparentColor,
                  textStyle: kBlackColor,
                  onPressed: () {
                    Navigator.pushNamed(context, "/register");
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
