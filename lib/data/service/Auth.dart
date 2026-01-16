import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:userprofile/core/constants.dart';
import 'package:userprofile/data/model/UserModel.dart';


class AuthService {
  Future<UserModel> login(String username, String password) async {
    try {
      final uri = Uri.parse(ApiEndpoints.baseurl + ApiEndpoints.endpoint);

      final bodyData = {'username': username, 'password': password};

      final response = await http.post(
        uri,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(bodyData),
      );

      if (response.statusCode == 200) {
        return UserModel.fromRawJson(response.body);
      } else {
        throw Exception(
            'Login failed with status: ${response.statusCode}, ${response.body}');
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }
}
