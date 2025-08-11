import 'package:flutter/material.dart';
import 'widget/_cbutton.dart';

class Calculator extends StatefulWidget{
  const Calculator({super.key});

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return CalculatorSate();
  }

}
class CalculatorSate extends State<Calculator>{
  String output = '0';
  String input = '0';
  String operator = '';
  double num1 = 0;
  double num2 = 0;

  void buttonPressed(String value){

    setState(() {
      print(value);
      if(output.startsWith("Error")){
         output = '0';
        input = '0';
         operator = '';
        num1 = 0;
        num2 = 0;
      }
      if(value.toLowerCase() == "c"){
         output = '0';
         input = '0';
         operator = '';
         num1 = 0;
         num2 = 0;
      }else if(value == '+' || value == '-' || value == '*' || value == '/' || value == '%'){
        num1 = double.tryParse(output) ?? 0;
        operator = value;
        output = '0';
      }else if(value == '='){
        num2 = double.tryParse(output) ?? 0;
        double result = 0;
        try{
          switch(operator){
            case '+':
            result = num1 + num2;
            break;

            case '-':
              result = num1 - num2;
              break;

            case '*' :
              result = num1 * num2;
              break;

            case "/" :
              if(num2 == 0){
                output = "Error: Division by zero";
                return;
              }
              result = num1 / num2;
              break;

            case '%' :
              if(num2 == 0){
                output = "Error: Division by zero";
                return;
              }
              result = num1 % num2;
              break;

            default :
              output = "Error: Invalid operator";
              return;
          }
          if(result == result.toInt()){
            output = result.toInt().toString();
          }else{
            output = result.toString();
          }

          operator = '';

        }catch(e){
          output = "Error";
          // Exception(e);
        }
      }else{
        if(output == '0' && value != '.'){
          output = value;
        }else if(value == '.' && output.contains('.')){
          output = "Many Data Error";
        }else{
          output +=value;
        }
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: Color(0xFF000000),

      ),
      body: Padding(padding: EdgeInsets.symmetric(vertical: 40, horizontal: 10),
      child: Column(

        children: [
          // Text("data", style: Theme.of(context).textTheme.bodyMedium),
          Expanded(
            child: Padding( padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Container(
                alignment: Alignment.bottomRight,
                child: Text(output.toString(), style:  TextStyle(fontSize: 50),),
              ),
            ),
          ),



          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              cButton(text: 'C',color: Color(0xFF8f8f94), textcolor: Colors.black, onClick: ()=> buttonPressed("C"),),
              cButton(text: '\u00B1', color: Color(0xFF8f8f94), textcolor: Colors.black, onClick: () => buttonPressed("\u00B1"),),
              cButton(text: '%', color: Color(0xFF8f8f94), textcolor: Colors.black,  onClick: ()=> buttonPressed("%"),),
              cButton(text: '\u00F7', color: Color(0xFFff9f03),  onClick: ()=> buttonPressed("/"),),
            ],
          ),
          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              cButton(text: '7', onClick: ()=> buttonPressed("7"),),
              cButton(text: '8', onClick: () => buttonPressed("8"),),
              cButton(text: '9', onClick: ()=> buttonPressed("9"),),
              cButton(text: '\u00D7',color: Color(0xFFff9f03), onClick: ()=> buttonPressed("*"),),
            ],
          ),

          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              cButton(text: '4', onClick: ()=> buttonPressed("4"),),
              cButton(text: '5', onClick: () => buttonPressed("5"),),
              cButton(text: '6', onClick: ()=> buttonPressed("6"),),
              cButton(text: '-',color: Color(0xFFff9f03), onClick: ()=> buttonPressed("-"),),
            ],
          ),

          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              cButton(text: '1', onClick: ()=> buttonPressed("1"),),
              cButton(text: '2', onClick: () => buttonPressed("2"),),
              cButton(text: '3', onClick: ()=> buttonPressed("3"),),
              cButton(text: '+', color: Color(0xFFff9f03), onClick: ()=> buttonPressed("+"),),
            ],
          ),


          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              cButton(text: '0', onClick: ()=> buttonPressed("0"), fixedSize: Size(150, 70),),

              cButton(text: '.', onClick: ()=> buttonPressed("."),),
              cButton(text: '=',  color: Color(0xFFff9f03), onClick: ()=> buttonPressed("="),),
            ],
          ),



        ],
      ),),
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
      
    );
  }

}