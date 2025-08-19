class Question {
  const Question({required this.text, required this.answers});

  final String text;
  final List<String> answers;

  List<String> getShuffledAnswers() {
    List<String> allAnswer = List.of(answers);

    allAnswer.shuffle();

    return allAnswer;
  }
}
