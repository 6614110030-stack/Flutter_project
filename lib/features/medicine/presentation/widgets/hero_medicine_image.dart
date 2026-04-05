import 'package:flutter/material.dart';

class HeroMedicineImage extends StatelessWidget {
  final String tag;
  final String? imageUrl;
  const HeroMedicineImage({super.key, required this.tag, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: tag,
      child: imageUrl != null
          ? Image.network(imageUrl!, width: 100, height: 100)
          : const Icon(Icons.medication, size: 100),
    );
  }
}
