import 'package:dio/dio.dart';
import 'package:flutter_ai_practice/model/model.dart';

class ApiService {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://jsonplaceholder.typicode.com/users';

  Future<List<User>> getUsers() async {
    try {
      Response response = await _dio.get(
        _baseUrl,
        options: Options(
          headers: {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
            'Accept': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((userJson) => User.fromJson(userJson)).toList();
      } else {
        throw Exception('خطا در دریافت اطلاعات کاربران');
      }
    } catch (e) {
      if (e is DioException) {
        print("خطای دیو: ${e.response?.statusCode}");
        print("پیام سرور: ${e.response?.data}");
      } else {
        print("خطای غیر منتظره: $e");
      }
      print(e);
      throw Exception('خطا رخ داد');
    }
  }
}
