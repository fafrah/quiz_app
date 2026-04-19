import 'package:flutter/material.dart';
import 'api_service.dart';
import 'question.dart';

class QuizScreen extends StatefulWidget {
  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final ApiService apiService = ApiService();

  List<Question> _questions = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  void loadQuestions() async {
    final questions = await apiService.fetchQuestions();
    setState(() {
      _questions = questions;
    });
  }

  void answerQuestion(String answer) {
    if (_answered) return;

    setState(() {
      _answered = true;

      if (answer == _questions[_currentQuestionIndex].correctAnswer) {
        _score++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      _answered = false;
      _currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_currentQuestionIndex >= _questions.length) {
      return Scaffold(
        body: Center(
          child: Text(
            'Final Score: $_score / ${_questions.length}',
            style: TextStyle(fontSize: 24),
          ),
        ),
      );
    }

    final question = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: Text('Quiz App')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${_currentQuestionIndex + 1}/${_questions.length}',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 10),
            Text(question.question, style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),

            ...question.options.map((option) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ElevatedButton(
                  onPressed: () => answerQuestion(option),
                  child: Text(option),
                ),
              );
            }),

            SizedBox(height: 20),

            if (_answered)
              ElevatedButton(onPressed: nextQuestion, child: Text('Next')),

            SizedBox(height: 20),

            Text('Score: $_score', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
