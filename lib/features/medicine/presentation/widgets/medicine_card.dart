import 'package:flutter/material.dart';
import '../../domain/entities/medicine.dart';

class MedicineCard extends StatelessWidget {
  final Medicine medicine;
  final VoidCallback? onTap;
  final bool isLoading;
  const MedicineCard({super.key, required this.medicine, this.onTap, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: isLoading ? 0.5 : 1.0,
      child: Card(
        child: ListTile(
          onTap: onTap,
          leading: Hero(
            tag: 'medicine-${medicine.id}',
            child: medicine.imageUrl != null
                ? Image.network(medicine.imageUrl!, width: 48, height: 48)
                : const Icon(Icons.medication, size: 48),
          ),
          title: Text(medicine.name),
          subtitle: Text(medicine.dosage),
        ),
      ),
    );
  }
}
