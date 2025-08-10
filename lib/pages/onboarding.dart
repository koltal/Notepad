import 'package:flutter/material.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 248, 248), // Set the background color for the entire page
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                "https://media.istockphoto.com/id/1179759543/vector/man-carry-taxes.jpg?s=612x612&w=0&k=20&c=JC3m4OhkvPJ-EPNiKrs4BRH-ziesrUH4Cb_0PlcK8tc="
              ),
              const SizedBox(height: 20),
              const Text("Feel the comfort of putting all things together, All your notes in one place", style: TextStyle(height: 2, fontSize: 14, textBaseline: TextBaseline.alphabetic), textAlign: TextAlign.center,),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                   Navigator.pushNamed(context, '/cgpa');
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    const Color.fromARGB(255, 65, 91, 239), // Set background color to purple
                  ),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0), // Set border radius
                    ),
                  ),
                ),
                child: const Text(
                  "Get Started Now",
                  style: TextStyle(color: Colors.white), // Set text color to white
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}