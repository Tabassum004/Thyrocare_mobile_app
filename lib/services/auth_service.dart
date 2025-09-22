import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static Future<bool> login(String user_id, String password) async {
    // final url = Uri.parse('http://10.0.2.2:8000/api/login');
    final url = Uri.parse('https://tabassum.pythonanywhere.com/api/login');
    final response = await http.post(
      url,
      headers: {'Content-type': 'application/json'},
      body: jsonEncode({
        'user_id': user_id,
        'password': password,
  }),
      );
    if(response.statusCode == 200){
      return true;
    } else{
      return false;
    }
}
}