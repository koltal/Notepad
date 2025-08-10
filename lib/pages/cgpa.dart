import 'package:flutter/material.dart';

class CgpaCalculator extends StatefulWidget {
  const CgpaCalculator({super.key});

  @override
  State<CgpaCalculator> createState() => _CgpaCalculator();
}

class _CgpaCalculator extends State<CgpaCalculator> {
  List<Map<String, dynamic>> items = []; 
  TextEditingController courseCodeController = TextEditingController();
  TextEditingController unitController = TextEditingController();
  TextEditingController gpaController = TextEditingController(); 
  double cgpa = 0.0;
  double totalGradePoint = 0.0;
  bool isCalculated = false;
  String degreeClass = "";
  

  // Method to convert GPA to grade points
  int getGradePoint(String gpa) {
    switch (gpa.toUpperCase()) { 
      case 'A':
        return 5;
      case 'B':
        return 4;
      case 'C':
        return 3;
      case 'D':
        return 2;
      case 'E':
        return 1;
      case 'F':
        return 0;
      default:
        return 0; 
    }
  }

  String getDegreeClass (double cgpa){
    if (cgpa >= 4.5){
      return "First Class";
    }
    else if (cgpa >= 3.5){
      return "Second Class Upper Division";
    }
    else if (cgpa >= 2.4){
      return "Second class lower Division";
    }
    else{
      return "Pass";
    }
  }
 
  

  

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
         appBar: AppBar(
        
        backgroundColor: const Color.fromARGB(255, 30, 89, 172),
        title: const Row(
          children: [
            
              Text('CGPA Calculator', style: TextStyle(color: Colors.white),),
          ],
        ),
        
      ),
     body: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
         
          children: [
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               if (isCalculated) Container(
                
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color.fromARGB(255, 241, 234, 234)),
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.all(10),
               
                child: Column(
                  children: [
                    const Text("GPA" ,style: TextStyle(fontSize: 18),),
                    Text("$cgpa", style: const TextStyle(fontSize: 33),),
                    Text(degreeClass),
                  ],
                )) else const Text("", style: TextStyle(fontSize: 33),),
                
               
              ],
            ),
            TextField(
              controller: courseCodeController,
              decoration: const InputDecoration(
                hintText: "Enter course code",
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(6))),
              ),
            ),
      
            const SizedBox(height: 20),
      
            TextField(
              controller: unitController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Enter course unit",
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(6))),
              ),
            ),
      
            const SizedBox(height: 20),
      
            TextField(
              controller: gpaController,
              decoration: const InputDecoration(
                hintText: "Enter Grade (A, B, C, D, E, F)",
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(6)),),
              ),
            ),
              const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  
                  onPressed: addNote,
                  child: const Text('Add'),
                ),
                ElevatedButton(
                  
                  onPressed:calculateCGPA,
                  
                    
                  child: const Text('Calculate GPA'),
                ),
                
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (BuildContext context, index) {
                  final item = items[index];
                  return ListTile(
                    title: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color.fromARGB(255, 224, 212, 212)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                          color: const Color.fromARGB(255, 237, 239, 241),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    const Text("course code", style: TextStyle(fontSize: 12),),
                                    Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                                  ],
                                ),
                                 IconButton(
                              onPressed: () => deleteItem(index),
                              icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                            
                            ),
                            
                            
                              ],
                            ),
                            
                          ),
                           const Divider(height: 20, thickness: 1, color: Color.fromARGB(255, 208, 206, 206)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            
                            children: [
                              Column(
                                children: [
                                  const Text("unit", style: TextStyle(fontSize: 12)),
                                  Text(item['unit'].toString()),
                                ],
                              ),
                              Column(
                                children: [
                                   const Text("GP", style: TextStyle(fontSize: 12),),
                                  Text(item['Gp'].toString()),
                                ],
                              ), 
                          Column(
                            children: [
                               const Text("Grade", style: TextStyle(fontSize: 12)),
                              Text(item['grade'].toString()),
                            ],
                          ), 
                            ],
                          ), 
                          
                         
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void addNote() {
    if (courseCodeController.text.isNotEmpty && 
        unitController.text.isNotEmpty && 
        gpaController.text.isNotEmpty) { 
      setState(() {
        int gradePoint = getGradePoint(gpaController.text); 
        items.add({
          'name': (courseCodeController.text.toUpperCase()),
          'unit': int.parse(unitController.text),
           'grade': (gpaController.text.toUpperCase()),
          'Gp': gradePoint, 
        });
        
        courseCodeController.clear();
        unitController.clear();
        gpaController.clear(); 
      });
    }
  }

  void calculateCGPA() {
    double totalGradePoints = 0;
    double totalUnits = 0;
    isCalculated = true;
   

    for (var item in items) {
      totalGradePoints += item['Gp'] * item['unit'];
      totalUnits += item['unit'];
    }

    cgpa = totalUnits > 0 ? (totalGradePoints / totalUnits) : 0.0; 
    setState(() {
      cgpa;
      totalGradePoint = totalGradePoints;
      degreeClass = getDegreeClass(cgpa);
    }); 
  }

  void deleteItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }
}