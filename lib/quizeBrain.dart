import 'questions.dart';

class Quizebrain {
  int _questionNumber = 0;
  final List<Questions> _questionsAnswers = [
    Questions(q:'Everything in Flutter is a widget.', a:true),
    Questions(q:'Flutter primarily uses the Java programming language for building apps.', a:false),
    Questions(q:'A StatelessWidget can change its internal state during its lifetime.', a:false),
    Questions(q:'The pubspec.yaml file is used to manage project assets and dependencies.', a:true),
    Questions(q:'Hot reload completely rebuilds the application from scratch and destroys the preserved state values.', a:false),
    Questions(q:'Flutter is a Google product', a:true),
    Questions(q:'The main() function is the entry point of a Flutter application.', a:true),
    Questions(q:'SizedBox is a component used to specify the distance between widgets on the screen. ', a:true),
  ];

  void nextQuestion(){
    if(_questionNumber < _questionsAnswers.length - 1){
      _questionNumber++;
    }
  }

  String getQuestionText(){
    return _questionsAnswers[_questionNumber].questionText;
  }

  bool getQuestionAnswer(){
    return _questionsAnswers[_questionNumber].questionAnswer;
  }

  bool isFinished (){
    if(_questionNumber >= _questionsAnswers.length - 1){
      return true;
    }
    else{
      return false;
    }
  }

  void reset(){
    _questionNumber = 0;
  }
}