import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(AdminDepositos());
}

class AdminDepositos extends StatelessWidget {
  const AdminDepositos({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Cuerpo());
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Administrador de Depositos")),
      body: Column(
        children: [
          imgPicture1(),
          const Padding(padding:EdgeInsets.symmetric(vertical: 8.0),
          child: Text("Depositos"),
          ),
          Flexible(child: listaDepositos()),
        ],
      ),
    );
  }
}

Future<List<dynamic>> leer(String url) async {
  final respuesta = await http.get(Uri.parse(url));

  return json.decode(respuesta.body);
}

Widget listaDepositos() {
  String url = "https://jritsqmet.github.io/web-api/depositos.json";

  return FutureBuilder(
    future: leer(url),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final item = data[index];
            return Card(
              color: const Color.fromARGB(216, 145, 138, 118),
              child: ListTile(
                title: Text(item['banco']),
                subtitle: Text("\S${item['monto']}"),
                leading: Image.network(item['detalles']['imagen_comprobante']),
                onTap: () => verMas(context, item),
                trailing: IconButton(
                  onPressed: () => (),
                  icon: Icon(Icons.arrow_right_rounded),
                ),
              ),
            );
          },
        );
      } else {
        return (CircularProgressIndicator());
      }
    },
  );
}

void verMas(BuildContext context, deposito) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(deposito['banco']),
      content: Column(
        children: [
          Image.network(deposito['detalles']['imagen_comprobante']),
          Text("\S${deposito['monto']}"),
          Text("Nombre: ${deposito['origen']['nombre']}"),
          Text("Tipo de cuenta: ${deposito['origen']['tipo_cuenta']}"),
          Text("Numero de cuenta: ${deposito['origen']['número_cuenta']}"),
          Text("Banco origen: ${deposito['origen']['banco_destino']}"),
        ],
      ),
    ),
  );
}

Widget imgPicture1() {
  return (Image.asset("assets/img/images.png"));
}
