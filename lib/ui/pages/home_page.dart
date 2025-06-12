import 'package:flutter/material.dart';
import 'package:rbac_flutter/cubit/auth_cubit.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/widgets/house_card.dart';
import 'package:rbac_flutter/ui/widgets/house_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
Widget header() {
  return BlocBuilder<AuthCubit, AuthState>(
    builder: (context, state) {
      if (state is AuthSuccess) {
        ImageProvider profileImage;
        if (state.user.photoUrl != null && state.user.photoUrl != '') {
          profileImage = NetworkImage(state.user.photoUrl.toString());
        } else {
          profileImage = AssetImage("assets/image_profile.png");
        }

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
                    image: profileImage,
                    fit: BoxFit.cover,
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

    Widget popularHouse() {
      return Container(
        margin: EdgeInsets.only(top: 30),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              HouseCard(
                name: "Kost A",
                address: "Telang Asri",
                imageUrl: "assets/image_destination1.png",
                rating: 4.8,
              ),
              HouseCard(
                name: "Kost B",
                address: "Graha Kamal",
                imageUrl: "assets/image_destination1.png",
                rating: 4.7,
              ),
              HouseCard(
                name: "Kost C",
                address: "Trunojoyo Residence",
                imageUrl: "assets/image_destination1.png",
                rating: 4.8,
              ),
              HouseCard(
                name: "Kost D",
                address: "Graha Trunojoyo",
                imageUrl: "assets/image_destination1.png",
                rating: 5.0,
              ),
              HouseCard(
                name: "Kost E",
                address: "Perumahan Telang Permai",
                imageUrl: "assets/image_destination1.png",
                rating: 4.8,
              ),
            ],
          ),
        ),
      );
    }

    Widget newHouse() {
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
            HouseTile(
              name: "Kost F",
              address: "Graha Kamal",
              imageUrl: "assets/image_destination1.png",
              rating: 4.5,
            ),
            HouseTile(
              name: "Kost G",
              address: "Perumahan Telang Indah",
              imageUrl: "assets/image_destination1.png",
              rating: 4.7,
            ),
            HouseTile(
              name: "Kost H",
              address: "Trunojoyo Residence",
              imageUrl: "assets/image_destination1.png",
              rating: 4.8,
            ),
            HouseTile(
              name: "Kost I",
              address: "Graha Trunojoyo",
              imageUrl: "assets/image_destination1.png",
              rating: 4.5,
            ),
          ],
        ),
      );
    }

    return ListView(
      children: [
        header(),
        popularHouse(),
        newHouse(),
      ],
    );
  }
}
