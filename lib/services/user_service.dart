import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../models/user.dart';

class UserService {
  final String url = 'https://jsonplaceholder.typicode.com/users';

  // CARGA INICIAL
  Future<List<User>> getUsers() async {
    try {
      debugPrint('Iniciando carga de usuarios...');
      final response = await http.get(Uri.parse(url));
      debugPrint('Código de estado: ${response.statusCode}');

      if (response.statusCode == 200) {
        debugPrint('Usuarios obtenidos correctamente');
        final List data = json.decode(response.body);
        return data.map((e) => User.fromJson(e)).toList();
      } else {
        throw Exception('Error en carga inicial');
      }
    } catch (e) {
      debugPrint('Error en getUsers: $e');
      throw Exception('Fallo en carga inicial');
    }
  }

  // RECARGA DESDE BOTÓN
  Future<List<User>> reloadUsers() async {
    try {
      debugPrint('Iniciando recarga de usuarios...');
      final response = await http.get(Uri.parse(url));
      debugPrint('Código de recarga: ${response.statusCode}');

      if (response.statusCode == 200) {
        debugPrint('Recarga exitosa de datos');
        final List data = json.decode(response.body);
        return data.map((e) => User.fromJson(e)).toList();
      } else {
        throw Exception('Error durante la recarga');
      }
    } catch (e) {
      debugPrint('Error en reloadUsers: $e');
      throw Exception('Fallo al recargar datos');
    }
  }
}
