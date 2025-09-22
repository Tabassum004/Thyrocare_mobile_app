import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // static const String _baseUrl = 'http://10.0.2.2:8000/'; // Replace with your actual base URL

  static Future<Map<String, dynamic>?> submitThyroTest({
    required String tsh,
    required String t3,
    required String tt4,
  }) async {
    // final url = Uri.parse('http://10.0.2.2:8000/mlapi/predict/');
    final url = Uri.parse('https://tabassum.pythonanywhere.com/mlapi/predict/');

    try {
      final parsedTSH = double.tryParse(tsh);
      final parsedT3 = double.tryParse(t3);
      final parsedTT4 = double.tryParse(tt4);

      print('Parsed TSH: $parsedTSH');
      print('Parsed T3: $parsedT3');
      print('Parsed TT4: $parsedTT4');

      if(parsedTSH == null || parsedT3 == null || parsedTT4 == null){
        print('One or more inputs are invalid numbers');
        return null;
      }

      final body = {
        'TSH': parsedTSH,
        'T3': parsedT3,
        'TT4': parsedTT4,
      };
      print("Sending Request body: $body");

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print('Error ${response.statusCode}: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Exception: $e');
      return null;
    }
  }
}
