import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';
import 'package:rbac_flutter/cubit/page_cubit.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/pages/kost_owner_register_page.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  Widget dynemicMenu() {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthSuccess) {
          final userRole = state.user.role;

          IconData menuIcon;
          String menuTitle;
          VoidCallback menuOntap;

          if (userRole == "admin") {
            menuIcon = Icons.admin_panel_settings;
            menuTitle = "Admin Dashboard";
            menuOntap = () {};
          } else if (userRole == "pengelola_kost") {
            menuIcon = Icons.home_work;
            menuTitle = "Kelola Kost";
            menuOntap = () {};
          } else {
            menuIcon = Icons.add_home_work;
            menuTitle = "Daftarkan Kost Anda";
            menuOntap = () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => KostOwnerRegisterPage(),
                ),
              );
            };
          }

          return MenuProfile(
            trailingIcon: Icons.chevron_right,
            leadingIcon: menuIcon,
            title: menuTitle,
            onTap: menuOntap,
          );
        } else {
          return SizedBox.shrink();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
          return const Center(child: CircularProgressIndicator());
        }

        String userName = "Nama User";
        String userRole = "-";

        if (state is AuthSuccess) {
          userName = state.user.name;
          userRole = state.user.role;
        }

        return Scaffold(
          backgroundColor: kBackgroundColor,
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              "Profile",
              style: purpleTextStyle.copyWith(fontWeight: bold),
            ),
            backgroundColor: kBackgroundColor,
          ),
          body: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: kGreyColor.withOpacity(.2),
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    userName,
                    style: blackTextStyle.copyWith(
                      fontWeight: bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 24),

                  /// Contoh penggunaan MenuProfile
                  MenuProfile(
                    leadingIcon: Icons.edit,
                    trailingIcon: Icons.chevron_right,
                    title: "Edit Profile",
                    onTap: () {
                      Navigator.pushNamed(context, "/edit-profile");
                    },
                  ),
                  const SizedBox(height: 12),
                  MenuProfile(
                    leadingIcon: Icons.lock,
                    trailingIcon: Icons.chevron_right,
                    title: "Ganti Password",
                    onTap: () {
                      Navigator.pushNamed(context, "/change-password");
                    },
                  ),
                  const SizedBox(height: 12),
                  dynemicMenu(),
                  const SizedBox(height: 12),
                  MenuProfile(
                    leadingIcon: Icons.logout,
                    title: "Log Out",
                    titleColor: Colors.red,
                    onTap: () {
                      context.read<AuthCubit>().signOut();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class MenuProfile extends StatelessWidget {
  final IconData leadingIcon;
  final IconData? trailingIcon;
  final String title;
  final VoidCallback onTap;
  final Color? titleColor;

  const MenuProfile({
    super.key,
    required this.leadingIcon,
    this.trailingIcon,
    required this.title,
    required this.onTap,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(100),
        ),
        child: Icon(leadingIcon, color: kPrimaryColor, size: 20),
      ),
      title: Text(
        title,
        style: blackTextStyle.copyWith(
          fontWeight: semiBold,
          color: titleColor ?? Colors.black,
        ),
      ),
      trailing:
          trailingIcon != null
              ? Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(trailingIcon, color: kPrimaryColor, size: 20),
              )
              : null,
    );
  }
}
