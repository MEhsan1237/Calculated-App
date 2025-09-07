 import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';


import 'myButton.dart';
void main()
{

  runApp(MaterialApp(
     debugShowCheckedModeBanner:  false,
    home: Scaffold(
      backgroundColor: Colors.black,
      body: HomePageC() ,
    ),
  ));
}

class HomePageC extends StatefulWidget {
  const HomePageC({super.key});

  @override
  State<HomePageC> createState() => _HomePageCState();
}

class _HomePageCState extends State<HomePageC> {
   String userInput = '';
   String answer = '';

   void equalPress(){
     String finaluserInput = userInput.replaceAll('x', '*');
     Parser p = Parser();
     Expression expression = p.parse(finaluserInput);
     ContextModel contextModel= ContextModel();
     double eval = expression.evaluate(EvaluationType.REAL, ContextModel());
     answer = eval.toString () ;

   }

  @override
  Widget build(BuildContext context) {


    return
      SafeArea(
        child: Align(alignment: Alignment.bottomRight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.end,

            children: [
              Expanded(flex: 1,
                child: Padding(
                  padding: const EdgeInsets.only(top: 6.0,right: 16.0),
                  child: Column(
                  children: [
                    SizedBox(height: 60,),
                    Align(alignment: Alignment.bottomRight,
                        child: Text(userInput.toString(),style: TextStyle(fontSize: 35,color: Colors.white),)),
                    SizedBox(height: 4.0,),
                    Align(alignment: Alignment.bottomRight,
                        child: Text(answer.toString(),style: TextStyle(fontSize: 25,color: Colors.yellow),))
                  ],
                                ),
                ),
              ),
              Container(
                child: Expanded(flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(0.0),
                    child: Align(alignment: Alignment.bottomRight,
                      child: SingleChildScrollView(
                        child: SizedBox(
                          width: 400,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,

                            mainAxisSize: MainAxisSize.min,


                            children: [
                              Row(
                                children: [
                                  Button1(title: 'AC', onpress: () {
                                    setState(() {
                                      userInput = '';
                                      answer = '';
                                    });
                                  },),
                                  SizedBox(width: 30,),
                                  Button1(title: '+/-', onpress: () {
                                    setState(() {
                                      userInput += '+/-';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '%', onpress: () {
                                    setState(() {
                                      userInput += '%';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '/', btcolor: Colors.orange,onpress: () {
                                    setState(() {
                                      userInput += '/';
                                    });
                                  },),SizedBox(width: 30,),
                                ],
                              ),
                              SizedBox(height: 6,),
                              Row(
                                children: [

                                  Button1(title: '7', onpress: () {
                                    setState(() {
                                      userInput += '7';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '8', onpress: () {
                                    setState(() {
                                      userInput += '8';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '9', onpress: () {
                                    setState(() {
                                      userInput += '9';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: 'x', btcolor: Colors.orange, onpress: () {
                                    setState(() {
                                      userInput += 'x';
                                    });
                                  },),]),
                              SizedBox(height: 6,),
                              Row(
                                children: [
                                  Button1(title: '4', onpress: () {
                                    setState(() {
                                      userInput += '4';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '5', onpress: () {
                                    setState(() {
                                      userInput += '5';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '6', onpress: () {
                                    setState(() {
                                      userInput += '6';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '-', btcolor: Colors.orange, onpress: () {
                                    setState(() {
                                      userInput += '-';
                                    });
                                  },),SizedBox(width: 30,),
                                ],
                              ),
                              SizedBox(height: 6,),
                              Row(
                                children: [
                                  Button1(title: '1', onpress: () {
                                    setState(() {
                                      userInput += '1';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '2', onpress: () {
                                    setState(() {
                                      userInput += '2';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '3', onpress: () {
                                    setState(() {
                                      userInput += '3';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '+', btcolor: Colors.orange ,onpress: () {
                                    setState(() {
                                      userInput += '+';
                                    });
                                  },),SizedBox(width: 30,),
                                ],
                              ),
                              SizedBox(height: 6,),
                              Row(
                                children: [
                                  Button1(title: '0', onpress: () {
                                    setState(() {
                                      userInput += '0';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '.', onpress: () {
                                    setState(() {
                                      userInput += '.';
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: 'DEL', onpress: () {
                                    setState(() {
                                      userInput = userInput.substring(0,userInput.length-1);
                                    });
                                  },),SizedBox(width: 30,),
                                  Button1(title: '=', btcolor: Colors.orange ,onpress: () {
                                    setState(() {
                                     equalPress();
                                    });
                                  },),SizedBox(width: 30,),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  ),
                ),
              ),

            ],
          ),
        ),
      );

  }

}


