import 'dart:convert';
import 'package:http/http.dart' as http;
import 'question.dart';

class ApiService {
  final String url =
      'https://opentdb.com/api.php?amount=10&category=9&difficulty=easy&type=multiple';

  Future<List<Question>> fetchQuestions() async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return (data['results'] as List)
            .map((json) => Question.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to fetch questions');
      }
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }
}
