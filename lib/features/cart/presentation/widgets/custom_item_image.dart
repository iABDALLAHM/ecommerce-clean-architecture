import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomItemImage extends StatelessWidget {
  const CustomItemImage({super.key, required this.imageUrl});
  final String imageUrl;
  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 26, horizontal: 10),
      decoration: BoxDecoration(color: colorScheme.surfaceContainerLowest),
      child: Center(
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          width: 53,
          height: 40,
          errorWidget: (context, url, error) {
            return Icon(Icons.download);
          },
        ),
      ),
    );
  }
}
