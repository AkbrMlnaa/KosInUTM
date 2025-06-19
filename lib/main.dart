import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';
import 'package:rbac_flutter/cubit/image_upload_cubit.dart';
import 'package:rbac_flutter/cubit/kost_cubit.dart';
import 'package:rbac_flutter/cubit/owner_kost_cubit.dart';
import 'package:rbac_flutter/cubit/page_cubit.dart';
import 'package:rbac_flutter/firebase_options.dart';
import 'package:rbac_flutter/ui/pages/add_kos.dart';
import 'package:rbac_flutter/ui/pages/change_password_page.dart';
import 'package:rbac_flutter/ui/pages/edit_profile_page.dart';
import 'package:rbac_flutter/ui/pages/get_started_page.dart';
import 'package:rbac_flutter/ui/pages/image_upload_pages.dart';
import 'package:rbac_flutter/ui/pages/kost_owner_register_page.dart';
import 'package:rbac_flutter/ui/pages/login_page.dart';
import 'package:rbac_flutter/ui/pages/main_page.dart';
import 'package:rbac_flutter/ui/pages/register_page.dart';
import 'package:rbac_flutter/ui/pages/splash_page.dart';
import 'package:google_fonts/google_fonts.dart';

 void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => PageCubit()),
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => OwnerKostCubit()),
        BlocProvider(create: (context) => ImageUploadCubit()),
        BlocProvider(create: (context) => KostCubit()),
      ],
      child: MaterialApp(
        theme: ThemeData(fontFamily: GoogleFonts.poppins().fontFamily),
        title: 'UTM HOUSE',
        debugShowCheckedModeBanner: false,
        routes: {
          "/": (context) => SplashPage(),
          "/get-started": (context) => GetStartedPage(),
          "/login": (context) => LoginPage(),
          "/register": (context) => RegisterPage(),
          "/main": (context) => MainPage(),
          "/change-password": (context) => ChangePasswordPage(),
          "/edit-profile": (context) => EditProfilePage(),
          "/kost-owner-register": (context) => KostOwnerRegisterPage(),
          '/image-upload': (context) => const ImageUploadPage(),
          "/add-kos": (context) => AddKos(),
        },
      ),
    );
  }
}
