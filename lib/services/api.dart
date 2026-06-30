import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  // Функция, которая вернет список товаров с бэка
  Future<List<dynamic>> fetchProducts() async {
    try {
      final response = await _dio.get(
        'https://697cc7c1889a1aecfeb3960e.mockapi.io/Hotel/items',
      );
      if (response.statusCode == 200) {
        return response.data as List<dynamic>;
      } else {
        throw Exception('Ошибка загрузки !');
      }
    } catch (e) {
      throw Exception('Не удалось связатся с сервером $e');
    }
  }
}
