import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rbac_flutter/cubit/page_cubit.dart';
import 'package:rbac_flutter/ui/pages/home_page.dart';
import 'package:rbac_flutter/ui/pages/setting_page.dart';
import 'package:rbac_flutter/ui/pages/transaction_page.dart';
import 'package:rbac_flutter/ui/pages/wallet_page.dart';
import 'package:rbac_flutter/ui/widgets/custom_button_navigation.dart';
import '../../shared/theme.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    Widget buildContent(int currentIndex) {
      switch (currentIndex) {
        case 0:
          return HomePage();
          break;
        case 1:
          return TransactionPage();
          break;
        case 2:
          return WalletPage();
          break;
        case 3:
          return SettingPage();
          break;
        default:
          return HomePage();
      }
    }

    Widget customButtonNavigation() {
      return Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          margin: EdgeInsets.only(
            bottom: 30,
            left: defaultMargin,
            right: defaultMargin,
          ),
          width: double.infinity,
          height: 60,
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CustomBottomNavigationItem(
                index: 0,
                imageUrl: "assets/icon_home.png",
              ),
              CustomBottomNavigationItem(
                index: 1,
                imageUrl: "assets/icon_booking.png",
              ),
              CustomBottomNavigationItem(
                index: 2,
                imageUrl: "assets/icon_card.png",
              ),
              CustomBottomNavigationItem(
                index: 3,
                imageUrl: "assets/icon_settings.png",
              ),
            ],
          ),
        ),
      );
    }

    return BlocBuilder<PageCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          backgroundColor: kBackgroundColor,
          body: Stack(
            children: [buildContent(currentIndex), customButtonNavigation()],
          ),
        );
      },
    );
  }
}
