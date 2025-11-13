import 'package:flutter/material.dart';

void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("La Valeur du compteur est : $compteur"),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur++;
                      });
                    },
                    child: Text("incrementer"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur = 0;
                      });
                    },
                    child: Text("reinitialiser"),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        compteur--;
                      });
                    },
                    child: Text("decrementer"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
