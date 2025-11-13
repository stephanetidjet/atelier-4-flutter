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
  double degre = 0;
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
                   Text("Merci de choisir le degre de rotation"),
          
          Slider(
            value: degre,
            min:0,
            max:360,
            onChanged: (Value) {
              setState(() {
                degre = Value;
              });
            },
          ),
          Text("le degre choisi est ${degre.toStringAsFixed(0)}"),
                  IconButton(onPressed: () { setState(() { compteur--; }); }, icon: 
                 Icon(Icons.remove)),
                 IconButton(onPressed: () { setState(() { compteur = 0; }); }, icon: 
                 Icon(Icons.refresh)),
                 IconButton(onPressed: () { setState(() { compteur++; }); }, icon: 
                 Icon(Icons.add)),
                ],
              ),
            ],
          ),
         
        ),
      ),
    );
  }
}
