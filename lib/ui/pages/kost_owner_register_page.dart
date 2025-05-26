import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rbac_flutter/cubit/owner_kost_cubit.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/widgets/custom_button.dart';
import 'package:rbac_flutter/ui/widgets/custom_input.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';

class KostOwnerRegisterPage extends StatefulWidget {
  const KostOwnerRegisterPage({super.key});

  @override
  State<KostOwnerRegisterPage> createState() => _KostOwnerRegisterPageState();
}

class _KostOwnerRegisterPageState extends State<KostOwnerRegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController noTelpController = TextEditingController();
  final TextEditingController nikController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();

  @override
  void dispose() {
    fullnameController.dispose();
    noTelpController.dispose();
    nikController.dispose();
    alamatController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final authState = context.read<AuthCubit>().state;
      String currentUserId = '';

      if (authState is AuthSuccess) {
        currentUserId = authState.user.id;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: kRedColor,
            content: const Text(
              "Anda harus login untuk mendaftar sebagai pemilik kost.",
            ),
          ),
        );
        return;
      }

      context.read<OwnerKostCubit>().register(
        fullname: fullnameController.text,
        noTelp: noTelpController.text,
        nik: nikController.text,
        alamat: alamatController.text,
        userId: currentUserId,
      );
    }
  }

  Widget submitButton() {
    return BlocConsumer<OwnerKostCubit, OwnerKostState>(
      listener: (context, state) {
        if (state is OwnerKostSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: kGreenColor,
              content: const Text("Pendaftaran pemilik kost berhasil!"),
            ),
          );
          Navigator.pop(context);
        } else if (state is OwnerKostFailed) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(backgroundColor: kRedColor, content: Text(state.error)),
          );
        }
      },
      builder: (context, state) {
        if (state is OwnerKostLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        return CustomButton(textButton: "Register", onPressed: _submitForm);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // <-- Mulai langsung dengan Scaffold
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Kost Owner Register',
          style: purpleTextStyle.copyWith(fontWeight: bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            Container(
              margin: const EdgeInsets.only(top: 30),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomInput(
                      controller: fullnameController,
                      textInputType: TextInputType.name,
                      hint: 'Nama Lengkap',
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama lengkap tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    CustomInput(
                      controller: noTelpController,
                      textInputType: TextInputType.phone,
                      hint: '628xxxxxxxxxx',
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nomor telepon tidak boleh kosong';
                        }
                        final RegExp phoneRegExp = RegExp(r'^[0-9]+$');
                        if (!phoneRegExp.hasMatch(value)) {
                          return 'Nomor telepon hanya boleh mengandung angka';
                        }
                        return null;
                      },
                    ),
                    CustomInput(
                      controller: nikController,
                      textInputType: TextInputType.number,
                      hint: 'NIK',
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'NIK tidak boleh kosong';
                        }
                        final RegExp phoneRegExp = RegExp(r'^[0-9]+$');
                        if (!phoneRegExp.hasMatch(value)) {
                          return 'Nomor telepon hanya boleh mengandung angka';
                        }
                        return null;
                      },
                    ),
                    CustomInput(
                      maxLine: 3,
                      controller: alamatController,
                      textInputType: TextInputType.text,
                      hint: 'Alamat',
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Alamat tidak boleh kosong';
                        }
                        return null;
                      },
                    ),
                    submitButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
