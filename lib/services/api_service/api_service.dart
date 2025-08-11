import 'package:dio/dio.dart';

import '../../models/user_model.dart';

class ApiService {
  final _dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com/',
      headers: {'Accept': 'application/json'},
    ),
  );
  Future<List<User>> getUsers() async {
    try {
      final response = await _dio.get('/users');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => User.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load users');
      }
    } catch (e, s) {
      print('$e $s');
      throw Exception('Error: $e');
    }
  }

  Future<User> getUserById(int id) async {
    try {
      final response = await _dio.get('https://jsonplaceholder.typicode.com/users/$id');
      if (response.statusCode == 200) {
        return User.fromJson(response.data);
      } else {
        throw Exception('Failed to load user');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
