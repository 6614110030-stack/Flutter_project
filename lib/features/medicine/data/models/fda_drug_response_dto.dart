import 'package:json_annotation/json_annotation.dart';
part 'fda_drug_response_dto.g.dart';

@JsonSerializable()
class FdaDrugResponseDto {
  final List<dynamic>? drugInteractions;
  final List<dynamic>? warnings;
  final List<dynamic>? dosageAndAdministration;
  final List<dynamic>? indicationsAndUsage;

  FdaDrugResponseDto({
    this.drugInteractions,
    this.warnings,
    this.dosageAndAdministration,
    this.indicationsAndUsage,
  });

  factory FdaDrugResponseDto.fromJson(Map<String, dynamic> json) => _$FdaDrugResponseDtoFromJson(json);
  Map<String, dynamic> toJson() => _$FdaDrugResponseDtoToJson(this);
}
