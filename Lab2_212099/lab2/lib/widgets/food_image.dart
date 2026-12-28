import 'package:flutter/material.dart';

class FoodImage extends StatelessWidget {
  final String url;

  const FoodImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(url,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stack) =>
            const Center(child: Icon(Icons.broken_image)));
  }
}
