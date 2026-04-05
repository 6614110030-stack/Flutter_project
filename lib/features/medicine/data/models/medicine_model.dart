import 'package:json_annotation/json_annotation.dart';
part 'medicine_model.g.dart';

@JsonSerializable()
class MedicineModel {
  int id = 0; // เปลี่ยนจาก Id ของ Isar เป็น int ธรรมดา
  late String name;
  late String dosage;
  late String instructions;
  late String category;
  String? imageUrl;
  late DateTime createdAt;
  late DateTime updatedAt;

  MedicineModel();

  factory MedicineModel.fromJson(Map<String, dynamic> json) => _$MedicineModelFromJson(json);
  Map<String, dynamic> toJson() => _$MedicineModelToJson(this);
}
