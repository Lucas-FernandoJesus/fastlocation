import 'package:dio/dio.dart';
import '../model/address_model.dart';

class AddressRepository {
  final Dio _dio = Dio();

  Future<Address?> getAddressByCep(String cep) async {
    try {
      final response = await _dio.get("https://viacep.com.br/ws/$cep/json/");
      if (response.data['erro'] == true) return null;
      return Address.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }
}
