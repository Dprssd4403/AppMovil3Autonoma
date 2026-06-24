import 'package:app_12/main.dart';
import 'package:flutter/material.dart';

//import 'package:firebase_database/firebase_database.dart';

class Guardarscreen extends StatelessWidget {
  const Guardarscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: formulario(context));
  }
}

Widget formulario(context) {
  TextEditingController placa = TextEditingController();
  TextEditingController marca = TextEditingController();
  TextEditingController precio = TextEditingController();

  return (Center(
    child: Container(
      width: 350,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(controller: placa),
          TextField(controller: marca),
          TextField(controller: precio),

          ElevatedButton(
            onPressed: () => guardar(placa, marca, precio),
            child: Text("Guardar"),
          ),

          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, "/leer"),
            child: Text("Leer"),
          ),
        ],
      ),
    ),
  ));
}
/*
Future<void> guardar(context, placa, marca, precio) async {
  DatabaseReference ref = FirebaseDatabase.instance.ref("autos/${placa.text}");

  await ref.set({
    "marca": marca.text,
    "precio": double.parse( precio.text ),
    
  });

}*/

Future<void> guardar(placa, marca, precio) async {
  await supabase.from('autos').insert({
    'placa': placa.text,
    'marca': marca.text,
    'precio': double.parse(precio.text),
  });
}
