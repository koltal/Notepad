import 'package:flutter/material.dart';

class Task extends StatefulWidget {
  const Task({super.key});

  @override
  State<Task> createState() => _Task();
}

class _Task extends State<Task> {
  List<Map<String, dynamic>> items = []; 
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         backgroundColor: const Color.fromARGB(255, 30, 89, 172),
         title: const Text('Notes', style: TextStyle(color: Colors.white),),
        
      ),
      
     body: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            const SizedBox(height: 20),
      
            TextField(
              controller: titleController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Tittle",
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(6))),
              ),
            ),
      
            const SizedBox(height: 20),
      
            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration:
               const InputDecoration(
                hintText: "Description",
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(6)),),
              ),
            ),
              // const SizedBox(height: 10),
            ElevatedButton(
                  
                  onPressed: addNote,
                  child: const Text('Add'),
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
                                Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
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
                               Expanded(child: Text(item['desc'].toString())),
                              
                          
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
    if (titleController.text.isNotEmpty && 
        descriptionController.text.isNotEmpty) { 
      setState(() {
       
        items.add({
          'title': (titleController.text.toUpperCase()),
          'desc': descriptionController.text,
           
        });
        
       titleController.clear();
        descriptionController.clear();
         
      });
    }
  }



  void deleteItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }
}