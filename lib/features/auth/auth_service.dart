import "dart:convert";

import "package:http/http.dart" as http;
import "package:marketing_agent_flutter/core/constants/constants.dart";
import "package:marketing_agent_flutter/models/login_model.dart";

class AuthService {
  Future<LoginModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final res = await http.post(
        Uri.parse("${Constants.backendUrl}/auth/login"),
        headers: {'Content-Type': "application/json"},
        body: jsonEncode({'username': username, 'password': password}),
      );

      if (!res.statusCode.toString().startsWith('20')) {
        throw jsonDecode(res.body)['error'];
      }

      return LoginModel.fromJson(res.body);
    } catch (error) {
      throw error.toString();
    }
  }
}
