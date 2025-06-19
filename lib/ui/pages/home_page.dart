import 'package:flutter/material.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/widgets/house_card.dart';
import 'package:rbac_flutter/ui/widgets/house_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rbac_flutter/cubit/kost_cubit.dart';
import 'package:rbac_flutter/models/kost_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Disarankan trigger fetchKosts di initState (StatefulWidget),
    // tapi jika di sini, pastikan tidak rebuild terus-menerus!
    context.read<KostCubit>().fetchKosts();

    Widget header() {
      return BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state is AuthSuccess) {
            return Container(
              margin: EdgeInsets.only(
                left: defaultMargin,
                right: defaultMargin,
                top: 30,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hi, ${state.user.name}",
                          style: blackTextStyle.copyWith(
                            fontSize: 24,
                            fontWeight: semiBold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 6),
                        Text(
                          state.user.role == "admin"
                              ? "Aku Admin"
                              : state.user.role == "pengelola_kost"
                                  ? "Owner Kost"
                                  : "Hello World",
                          style: greyTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: light,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage("assets/image_profile.png"),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return SizedBox();
          }
        },
      );
    }

    Widget popularHouse(List<Kost> kosts) {
      final popular = kosts.take(5).toList();
      return Container(
        margin: EdgeInsets.only(top: 30),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: popular
                .map<Widget>((kost) => HouseCard(kost: kost))
                .toList(),
          ),
        ),
      );
    }

    Widget newHouse(List<Kost> kosts) {
      final newKost = kosts.length > 5 ? kosts.sublist(5) : [];
      return Container(
        margin: EdgeInsets.only(
          top: 30,
          left: defaultMargin,
          right: defaultMargin,
        ),
        child: Column(
          children: [
            Text(
              "New Boarding House",
              style: blackTextStyle.copyWith(
                fontSize: 18,
                fontWeight: semiBold,
              ),
            ),
            ...newKost.map<Widget>((kost) => HouseTile(kost: kost)),
          ],
        ),
      );
    }

    return BlocBuilder<KostCubit, KostState>(
      builder: (context, state) {
        if (state is KostLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is KostLoaded) {
          final kosts = state.kosts;
          return ListView(
            children: [header(), popularHouse(kosts), newHouse(kosts)],
          );
        } else if (state is KostError) {
          return Center(child: Text('Error: ${state.message}'));
        }
        return Center(child: Text('No data'));
      },
    );
  }
}