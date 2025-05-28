import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:rbac_flutter/cubit/owner_kost_cubit.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/widgets/custom_button.dart';
import 'package:rbac_flutter/ui/widgets/custom_input.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';
import 'package:rbac_flutter/models/owner_kost_model.dart';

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

  bool _isEditing = false;
  OwnerKostModel? _currentOwnerKost;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchInitialData();
    });
  }

  void _fetchInitialData() {
    final authState = context.read<AuthCubit>().state;
    if (authState is AuthSuccess) {
      context.read<OwnerKostCubit>().fetchOwnerKost(authState.user.id);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: kRedColor,
          content: const Text(
            "Anda harus login untuk melihat status pemilik kost.",
          ),
        ),
      );
    }
  }

  void _clearFormFields() {
    fullnameController.clear();
    noTelpController.clear();
    nikController.clear();
    alamatController.clear();
  }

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
              "Anda harus login untuk mendafltar sebagai pemilik kost.",
            ),
          ),
        );
        return;
      }

      if (_isEditing && _currentOwnerKost != null) {
        context.read<OwnerKostCubit>().updateOwnerKost(
          fullname: fullnameController.text,
          noTelp: noTelpController.text,
          nik: nikController.text,
          alamat: alamatController.text,
          userId: currentUserId,
        );
      } else {
        context.read<OwnerKostCubit>().register(
          fullname: fullnameController.text,
          noTelp: noTelpController.text,
          nik: nikController.text,
          alamat: alamatController.text,
          userId: currentUserId,
        );
      }
    }
  }

  void _enableEditing(OwnerKostModel ownerKostData) {
    setState(() {
      _isEditing = true;
      fullnameController.text = ownerKostData.fullname;
      noTelpController.text = ownerKostData.noTelp;
      nikController.text = ownerKostData.nik;
      alamatController.text = ownerKostData.alamat;
    });
  }

  void _deleteOwnerKost(String userId) {
    // <<< GANTI DARI `int ownerId` MENJADI `String userId`
    context.read<OwnerKostCubit>().deleteOwnerKost(userId);
    // Navigator.pop(context);
  }

  Widget _buildRegistrationForm(BuildContext context, bool isLoading) {
    return Column(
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
            final RegExp nikRegExp = RegExp(r'^[0-9]+$');
            if (!nikRegExp.hasMatch(value)) {
              return 'NIK hanya boleh mengandung angka';
            }
            if (value.length != 16) {
              return 'NIK harus 16 digit';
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
        const SizedBox(height: 20),
        isLoading
            ? const Center(child: CircularProgressIndicator())
            : CustomButton(
              textButton: _isEditing ? "Update Data" : "Register",
              onPressed: _submitForm,
            ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStatusDisplay(BuildContext context, OwnerKostModel ownerKost) {
    String statusText;
    Color statusColor;
    String lottieAsset;

    switch (ownerKost.status) {
      case 'PENDING':
        statusText = 'Status Pendaftaran: Menunggu Persetujuan';
        statusColor = Colors.orange;
        lottieAsset = 'assets/lottie/pending-document.json';
        break;
      case 'REJECTED':
        statusText = 'Status Pendaftaran: Ditolak';
        statusColor = kRedColor;
        lottieAsset = 'assets/lottie/rejected.json';
        break;
      default:
        statusText = 'Status Tidak Dikenal';
        statusColor = Colors.grey;
        lottieAsset = 'assets/lottie/unknown.json';
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (lottieAsset.isNotEmpty)
          Lottie.asset(
            lottieAsset,
            width: 300,
            height: 300,
            fit: BoxFit.contain,
            repeat: true,
          ),
        const SizedBox(height: 20),
        Text(
          statusText,
          style: purpleTextStyle.copyWith(
            fontSize: 20,
            fontWeight: bold,
            color: statusColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        Text('Nama: ${ownerKost.fullname}', style: blackTextStyle),
        Text('No. Telp: ${ownerKost.noTelp}', style: blackTextStyle),
        Text('NIK: ${ownerKost.nik}', style: blackTextStyle),
        Text('Alamat: ${ownerKost.alamat}', style: blackTextStyle),
        const SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CustomButton(
              width: 120,
              textButton: "Edit Data",
              onPressed: () {
                _enableEditing(ownerKost);
              },
              backgroudColor: kPrimaryColor,
            ),
            CustomButton(
              width: 120,
              textButton: "Hapus Data",
              onPressed: () {
                showDialog(
                  context: context,
                  builder:
                      (ctx) => AlertDialog(
                        title: const Text("Konfirmasi Hapus"),
                        content: const Text(
                          "Apakah Anda yakin ingin menghapus data pemilik kost ini?",
                        ),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () {
                              Navigator.of(ctx).pop();
                            },
                            child: const Text("Batal"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.of(ctx).pop();
                              _deleteOwnerKost(ownerKost.userId);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kRedColor,
                            ),
                            child: const Text(
                              "Hapus",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                );
              },
              backgroudColor: kRedColor,
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Kost Owner Register',
          style: purpleTextStyle.copyWith(fontWeight: bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: BlocConsumer<OwnerKostCubit, OwnerKostState>(
          listener: (context, state) {
            if (state is OwnerKostSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: kGreenColor,
                  content: Text(
                    "Operasi berhasil! Status: ${state.ownerKost?.status ?? 'Dihapus'}",
                  ),
                ),
              );
              setState(() {
                _isEditing = false;
                if (state.ownerKost == null) {
                  _currentOwnerKost = null;
                  _clearFormFields();
                } else {
                  _currentOwnerKost = state.ownerKost;
                }
              });
            } else if (state is OwnerKostFailed) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: kRedColor,
                  content: Text(state.error),
                ),
              );
            } else if (state is OwnerKostLoaded) {
              setState(() {
                _currentOwnerKost = state.kostOwner;
                _isEditing = false;

                if (state.kostOwner == null) {
                  _clearFormFields();
                }
              });
            }
          },
          builder: (context, state) {
            if (state is OwnerKostLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final OwnerKostModel? dataToShow =
                (state is OwnerKostLoaded)
                    ? state.kostOwner
                    : (state is OwnerKostSuccess)
                    ? state.ownerKost
                    : _currentOwnerKost;

            if (dataToShow != null && !_isEditing) {
              return ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 30),
                    child: _buildStatusDisplay(context, dataToShow),
                  ),
                ],
              );
            } else {
              return ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 30),
                    child: Form(
                      key: _formKey,
                      child: _buildRegistrationForm(
                        context,
                        state is OwnerKostLoading,
                      ),
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
