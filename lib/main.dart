import 'package:flutter/material.dart';
import 'package:quizeller/quizeBrain.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

Quizebrain quizeBrain = Quizebrain();

void main() {
  runApp(const Quizzler());
}

class Quizzler extends StatelessWidget {
  const Quizzler({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFFFFEEDD),
        appBar: AppBar(
          backgroundColor: Color(0xFFFFEEDD),
          title: Center(
              child: Text(
                'QUIZZLER',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold,
                ),
            ),
          ),
        ),
        body: Container(
          margin: EdgeInsets.all(25.0),
          decoration: BoxDecoration(
            color: Color(0xFFFFB88C),
            borderRadius: BorderRadius.circular(25.0),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: QuizePage(),
          ),
        ),
      ),
    );
  }
}

class QuizePage extends StatefulWidget {
  const QuizePage({super.key});
  @override
  State<QuizePage> createState() => _QuizePageState();
}
class _QuizePageState extends State<QuizePage> {

  List<Icon> scoreKeeper = [];

  void checkAnswer(bool userPicked){
    bool correctAnswer = quizeBrain.getQuestionAnswer();
    setState(() {
      if(quizeBrain.isFinished() == true){
        Alert(
          context: context,
          title: 'Finished',
          desc: 'You\'have reached the end of this quize.',
        ).show();

        quizeBrain.reset();
        scoreKeeper = [];
      }
      else{
      if(correctAnswer == userPicked){
      scoreKeeper.add(Icon(Icons.check, color: Colors.greenAccent));
      }
      else{
      scoreKeeper.add(Icon(Icons.close, color: Colors.redAccent));
      }
      quizeBrain.nextQuestion();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          flex: 5,
          child: Padding(
            padding: EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                quizeBrain.getQuestionText(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25.0,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4B3B2A),
                ),
              ),
            ),
          ),
        ),
        Container(
          height: 100.0,
          width: 200.0,
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Color(0xFFA8D5BA),
                //foregroundColor: Colors.white,
              ),
              child: Text(
                'True',
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 20.0,
                ),
              ),
              onPressed: () {
                checkAnswer(true);
              },
            ),
          ),
        ),
        Container(
          height: 100.0,
          width: 200.0,
          child: Padding(
            padding: EdgeInsets.all(15.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Color(0xFFF28C8C),
              ),
              child: Text(
                'False',
                style: TextStyle(
                  fontSize: 20.0,
                  color: Color(0xFFFFFFFF),
                ),
              ),
              onPressed: () {
                checkAnswer(false);
              },
            ),
          ),
        ),
        Row(
          children: scoreKeeper,
        ),
      ],
    );
  }
}



