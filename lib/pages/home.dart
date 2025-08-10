

import 'package:flutter/material.dart';

class CalculatorApp extends StatefulWidget {
  const CalculatorApp({super.key});

  @override
  State<CalculatorApp> createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  double result =0;
  TextEditingController firstValueController = TextEditingController();
    TextEditingController secondValueController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        
        children: [
         
          TextField(
            controller: firstValueController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: "Enter First value", border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(6)))),
          ),
          const SizedBox(height: 10,),

            TextField(
            controller: secondValueController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: "Enter Second value", border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(6)))),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: addValues, 
                child: const Text('Add')),

               ElevatedButton(
                onPressed: subtractValues,
                 child: const Text('subtract')),

              ElevatedButton(
                onPressed: resetValues, 
                child: const Text('reset')),
            ],
          ),
          
          const SizedBox(height: 20,),

          Container(
            padding: const EdgeInsets.all(16),
           
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color.fromARGB(255, 224, 212, 212),),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text("results: $result", 
            style: const TextStyle(fontWeight: FontWeight.bold),),
          ),
        ],
      )
    );
  }

  void addValues() {
    double  firstValue = double.parse(firstValueController.text);
    double  secondValue = double.parse(secondValueController.text);
    
   setState(() {
       result = firstValue + secondValue;
   });
  }

   void subtractValues() {
    double  firstValue = double.parse(firstValueController.text);
    double  secondValue = double.parse(secondValueController.text);

   setState(() {
       result = firstValue - secondValue;
   });
  }
  void resetValues(){
    
    setState(() {
       firstValueController.clear(); 
    secondValueController.clear(); 
      result = 0;
    });
  }

 
}