import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class ContadorPage extends StatefulWidget {
  const ContadorPage({super.key});

  @override
  State<ContadorPage> createState() => _ContadorPageState();
}

class _ContadorPageState extends State<ContadorPage> {
  int counter= 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child: Text('Numero: $counter', style: TextStyle(fontSize: 30),),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: (){
          print(counter);
          if(counter >= 5) return;
          setState(() {
            
          });
           counter++;
        }),
        ); 
       ;
  }
}