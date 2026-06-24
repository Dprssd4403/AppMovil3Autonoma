import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Leerscreen extends StatelessWidget {
  const Leerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: lista(),
    );
  }
}

Future<List<dynamic>> leerFire() async {
  final ref = FirebaseDatabase.instance.ref();
  final snapshot = await ref.child('autos/').get();

  if (snapshot.exists) {
    print(snapshot.value);

    return snapshot.children.map((child) {
      final data = Map.from(child.value as Map);
      return {
        "placa": child.key,
        "marca": data['marca'],
        "precio": data['precio'],
      };
    }).toList();
  } else {
    return [];
  }
}
Widget lista() {
  return FutureBuilder(
      future: leerFire(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasData) {
          final data = snapshot.data!;

          return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];

                return ListTile(
                  title: Text(item['placa']),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        // --- INICIO DEL MODAL MEJORADO ---
                        return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20), // Bordes más suaves y modernos
                          ),
                          icon: const Icon(
                            Icons.info_outline,
                            size: 40,
                            color: Colors.blueAccent, // Icono superior estilizado
                          ),
                          title: Text(
                            "Detalle del Vehículo",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[800],
                            ),
                          ),
                          content: Card(
                            elevation: 0,
                            color: Colors.grey[100], // Fondo sutil para contrastar la info
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ListTile(
                                    leading: const CircleAvatar(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                      child: Icon(Icons.directions_car),
                                    ),
                                    title: const Text("Placa", style: TextStyle(fontSize: 12, color: Colors.grey)),
                                    subtitle: Text(
                                      item['placa'] ?? 'Sin placa',
                                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  const Divider(height: 1, indent: 70), // Línea divisoria elegante
                                  ListTile(
                                    leading: const CircleAvatar(
                                      backgroundColor: Colors.orange,
                                      foregroundColor: Colors.white,
                                      child: Icon(Icons.branding_watermark),
                                    ),
                                    title: const Text("Marca", style: TextStyle(fontSize: 12, color: Colors.grey)),
                                    subtitle: Text(
                                      item['marca'] ?? 'Sin marca',
                                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  const Divider(height: 1, indent: 70),
                                  ListTile(
                                    leading: const CircleAvatar(
                                      backgroundColor: Colors.green,
                                      foregroundColor: Colors.white,
                                      child: Icon(Icons.attach_money),
                                    ),
                                    title: const Text("Precio", style: TextStyle(fontSize: 12, color: Colors.grey)),
                                    subtitle: Text(
                                      item['precio'] != null ? "\$${item['precio']}" : 'N/A',
                                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          actionsAlignment: MainAxisAlignment.center, // Botón centrado
                          actions: [
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.blueAccent,
                                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cerrar", style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        );
                        // --- FIN DEL MODAL MEJORADO ---
                      },
                    );
                  },
                );
              });
        } else {
          return const Center(child: Text("NO HAY DATA"));
        }
      });
}