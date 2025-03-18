import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:rbac_flutter/shared/theme.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Main Page"),
            HugeIcon(icon: HugeIcons.strokeRoundedHome05, color: kBlackColor),
          ],
        ),
      ),
    );
  }
}
