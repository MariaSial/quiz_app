// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:quiz_app/answer_widget.dart';
// import 'package:quiz_app/data/questions.dart';

// class QuestionsScreen extends StatefulWidget {
//   const QuestionsScreen({super.key, required this.onSelectedAnswer});

//   final void Function(String) onSelectedAnswer;

//   @override
//   State<StatefulWidget> createState() {
//     return _QuestionsScreenState();
//   }
// }

// class _QuestionsScreenState extends State<QuestionsScreen> {
//   var currentQuestionIndex = 0;

//   void answerQuestion(String answer) {
//     setState(() {
//       if (currentQuestionIndex < questions.length - 1) {
//         currentQuestionIndex = currentQuestionIndex + 1;
//         widget.onSelectedAnswer(answer);
//       } else {
//         currentQuestionIndex = 0;
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     var question = questions[currentQuestionIndex];
//     return Container(
//       padding: EdgeInsets.all(40),
//       width: double.infinity,
//       child: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Text(
//               question.text,
//               textAlign: TextAlign.center,
//               style: GoogleFonts.lato(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//             SizedBox(height: 20),
//             ...question.getShuffledAnswers().map((answerText) {
//               return Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8.0),
//                 child: AnswerWidget(
//                   answer: answerText,
//                   onPressed: () {
//                     answerQuestion(answerText);
//                   },
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_app/answer_widget.dart';
import 'package:quiz_app/data/questions.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectedAnswer});

  final void Function(String) onSelectedAnswer;

  @override
  State<StatefulWidget> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;

  // void answerQuestion(String answer) {
  //   setState(() {
  //     if (currentQuestionIndex < questions.length - 1) {
  //       currentQuestionIndex = currentQuestionIndex + 1;
  //       widget.onSelectedAnswer(answer);
  //     } else {
  //        currentQuestionIndex = 0;
  //     }
  //   });
  // }

  void answerQuestion(String answer) {
    widget.onSelectedAnswer(answer); // Send answer to parent

    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      }
      // No else — parent handles results screen
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestionIndex];
    final answers = question.getShuffledAnswers(); // ✅ compute ONCE

    return Container(
      padding: const EdgeInsets.all(40),
      width: double.infinity,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              question.text,
              textAlign: TextAlign.center,
              style: GoogleFonts.lato(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Answers in a grid, using the single computed `answers` list
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // two options per row
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 3, // adjust to taste
              ),
              itemCount: answers.length,
              itemBuilder: (context, index) {
                final answerText = answers[index];
                return AnswerWidget(
                  answer: answerText,
                  onPressed: () {
                    answerQuestion(answerText);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
