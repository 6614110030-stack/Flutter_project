import 'package:dio/dio.dart';
import '../models/fda_drug_response_dto.dart';

abstract class MedicineRemoteDataSource {
  Future<FdaDrugResponseDto> fetchDrugInfo(String name);
}

class MedicineRemoteDataSourceImpl implements MedicineRemoteDataSource {
  final Dio dio;
  MedicineRemoteDataSourceImpl(this.dio);

  @override
  Future<FdaDrugResponseDto> fetchDrugInfo(String name) async {
    final response = await dio.get(
      'https://api.fda.gov/drug/label.json',
      queryParameters: {'search': 'openfda.generic_name:$name'},
    );
    return FdaDrugResponseDto.fromJson(response.data);
  }
}
