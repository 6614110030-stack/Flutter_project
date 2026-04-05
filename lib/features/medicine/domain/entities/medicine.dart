import 'package:freezed_annotation/freezed_annotation.dart';

part 'medicine.freezed.dart';

@freezed
class Medicine with _$Medicine {
  const factory Medicine({
    required int id,
    required String name,
    required String dosage,
    required String instructions,
    required String category,
    String? imageUrl,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Medicine;
}
