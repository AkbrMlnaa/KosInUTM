import 'package:flutter/material.dart';
import 'package:rbac_flutter/shared/theme.dart';
import 'package:rbac_flutter/ui/pages/detail_page.dart';
import 'package:rbac_flutter/models/kost_model.dart';

class HouseTile extends StatelessWidget {
  final Kost kost;

  const HouseTile({super.key, required this.kost});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(kost: kost)),
        );
      },
      child: Container(
        margin: EdgeInsets.only(top: 16),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kWhiteColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 70,
              margin: EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image:
                      kost.imageUrls.isNotEmpty &&
                              kost.imageUrls[0].startsWith('http')
                          ? NetworkImage(kost.imageUrls[0])
                          : AssetImage(
                                kost.imageUrls.isNotEmpty
                                    ? kost.imageUrls[0]
                                    : "assets/image_destination1.png",
                              )
                              as ImageProvider,
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kost.nama,
                    style: blackTextStyle.copyWith(
                      fontWeight: medium,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Rp. ${kost.harga}",
                    style: greyTextStyle.copyWith(fontWeight: light),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 20,
                  width: 20,
                  margin: EdgeInsets.only(right: 2),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/icon_star.png"),
                    ),
                  ),
                ),
                Text(
                  kost.rating.toString(),
                  style: blackTextStyle.copyWith(fontWeight: medium),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
