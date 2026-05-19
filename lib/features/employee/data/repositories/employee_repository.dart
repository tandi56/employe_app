import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../model/employee_model.dart';

class EmployeeRepository {
  final Dio dio = DioClient.dio;

  Future<List<EmployeeModel>> getEmployees() async {
    final response = await dio.get('api/karyawan/all');

    return (response.data['values'] as List)
        .map((e) => EmployeeModel.fromJson(e))
        .toList();
  }

  Future<void> insertEmployee(EmployeeModel employee) async {
    final body = [employee.toJson()];

    print("BODY POST:");
    print(body);

    final response = await dio.post('karyawan/insert', data: body);

    print("STATUS:");
    print(response.statusCode);

    print("INSERT RESPONSE:");
    print(response.data);
  }
}
