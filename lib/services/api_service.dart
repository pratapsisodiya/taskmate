import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _quoteUrl = 'https://api.quotable.io/random';

  Future<Map<String, String>> fetchRandomQuote() async {
    try {
      final response = await http.get(Uri.parse(_quoteUrl));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'quote': data['content'] ?? 'Stay positive, work hard, make it happen.',
          'author': data['author'] ?? 'Unknown',
        };
      } else {
        throw Exception('Failed to load quote');
      }
    } catch (e) {
      return {
        'quote': 'Stay positive, work hard, make it happen.',
        'author': 'Unknown',
      };
    }
  }
}
