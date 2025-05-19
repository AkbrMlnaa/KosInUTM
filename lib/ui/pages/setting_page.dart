import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';
import 'package:rbac_flutter/cubit/page_cubit.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/pages/transaction_page.dart';
import 'package:rbac_flutter/ui/pages/wallet_page.dart';
import 'package:rbac_flutter/ui/widgets/custom_button.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    Widget dynamicMenu() {
      return BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state is AuthSuccess) {
            final userRole = state.user.role;

            return GestureDetector(
              onTap: () {
                if (userRole == "admin") {
                  context.read<PageCubit>().setPage(0);
                } else if (userRole == "pengelola_kost") {
                  context.read<PageCubit>().setPage(1);
                } else {
                  context.read<PageCubit>().setPage(2);
                }
              },
              child: Text(
                userRole == "admin"
                    ? "Aku Admin"
                    : userRole == "pengelola_kost"
                    ? "Kelola Kost"
                    : "Daftarkan Kost Anda",
              ),
            );
          } else {
            return SizedBox.shrink(); // Atau widget lain jika state tidak sukses
          }
        },
      );
    }

    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailed) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(backgroundColor: kRedColor, content: Text(state.error)),
          );
        } else if (state is AuthInitial) {
          context.read<PageCubit>().setPage(0);

          Navigator.pushNamedAndRemoveUntil(
            context,
            "/login",
            (route) => false,
          );
        }
      },
      builder: (context, state) {
        if (state is AuthLoading) {
          return Center(child: CircularProgressIndicator());
        }

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: CustomButton(
                textButton: "Log Out",
                onPressed: () {
                  context.read<AuthCubit>().signOut();
                },
                width: 220,
              ),
            ),
            SizedBox(height: 25),
            dynamicMenu(),
          ],
        );
      },
    );
  }
}
