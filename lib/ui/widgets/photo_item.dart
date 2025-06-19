import 'package:flutter/material.dart';

class PhotoItem extends StatelessWidget {
  final String imageUrl;
  final bool isSelected;

  const PhotoItem({super.key, required this.imageUrl, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: isSelected ? Border.all(color: Colors.blue, width: 3) : null,
        image: DecorationImage(
          fit: BoxFit.cover,
          image:
              imageUrl.startsWith('http')
                  ? NetworkImage(imageUrl)
                  : AssetImage(imageUrl) as ImageProvider,
        ),
      ),
    );
  }
}
