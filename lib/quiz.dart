import 'package:flutter/material.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/results_screen.dart';
import 'package:quiz_app/start_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<StatefulWidget> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  var activeScreen = 'start-screen';

  List<String> selectedAnser = [];

  void startQuiz() {
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void updateAnswer(String answer) {
    selectedAnser.add(answer);
    if (selectedAnser.length == questions.length) {
      setState(() {
        activeScreen = 'result-screen';
        //selectedAnser = [];
      });
    }
  }

  // void restartClicked() {
  //   setState(() {
  //     startQuiz();
  //     selectedAnser = [];
  //   });
  // }

  void restartClicked() {
    setState(() {
      activeScreen = 'start-screen'; // Show StartScreen again
      selectedAnser = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget currentScreen = StartScreen(startQuiz: startQuiz);

    if (activeScreen == 'result-screen') {
      currentScreen = ResultsScreen(
        chosenAnswers: selectedAnser,
        onRestartClicked: restartClicked,
      );
    }

    if (activeScreen == 'questions-screen') {
      currentScreen = QuestionsScreen(onSelectedAnswer: updateAnswer);
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 78, 13, 151),
                const Color.fromARGB(255, 107, 15, 168),
              ],
            ),
          ),
          child: currentScreen,
        ),
      ),
    );
  }
}
