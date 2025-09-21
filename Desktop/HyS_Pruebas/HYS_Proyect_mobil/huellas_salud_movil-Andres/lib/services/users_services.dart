import 'package:dio/dio.dart';
import '../models/users.dart';

class UserService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://huellassalud.onrender.com/internal/',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  Future<List<User>> fetchUsers({int limit = 20, int offset = 0}) async {
    try {
      final response = await _dio.get(
        'user/list-users',
        queryParameters: {'limit': limit, 'offset': offset},
      );

      if (response.statusCode == 200) {
        final List<dynamic> results = response.data;

        // Mapear solo los datos que vienen en results sin hacer peticiones extra
        final List<User> users = results.map((item) {
          final data = item['data'] ?? {};

          return User(
            name: data['name'] ?? 'Sin nombre',
            lastName: data['lastName'] ?? '',
            role: data['role'] ?? 'Usuario',
            documentNumber: data['documentNumber']?.toString() ?? ''
          );
        }).toList();

        return users;
      } else {
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception('Error: ${e.response!.statusCode} - ${e.response!.data}');
      } else {
        throw Exception('Network error: ${e.message}');
      }
    }
  }

  Future<User> fetchUserById(String id) async {
    try {
      final response = await _dio.get('user/$id');

      if (response.statusCode == 200) {
        return User.fromJson(response.data);
      } else {
        throw Exception('Failed to load user');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception('Error: ${e.response!.statusCode}');
      } else {
        throw Exception('Network error: ${e.message}');
      }
    }
  }

  // Método para actualizar el rol de un usuario (simulado)
  Future<void> updateUserRole(String userId, String newRole) async {
    // En una aplicación real, aquí harías una llamada PUT/PATCH a la API
    await Future.delayed(const Duration(milliseconds: 500)); // Simula delay de red
  }

  // Método para actualizar el estado de un usuario (simulado)
  Future<void> updateUserStatus(String userId, String newStatus) async {
    // En una aplicación real, aquí harías una llamada PUT/PATCH a la API
    await Future.delayed(const Duration(milliseconds: 500)); // Simula delay de red
  }
}