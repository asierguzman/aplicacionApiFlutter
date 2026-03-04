import 'package:flutter/material.dart';
import 'package:flutter_application_1/api/api_conexion.dart';

Color estado = ApiConexion.estadoColor;

class PantallaInicial extends StatefulWidget {
  const PantallaInicial({super.key});

  @override
  State<PantallaInicial> createState() => _PantallaInicialState();
}

class _PantallaInicialState extends State<PantallaInicial> {
  @override
  void initState() {
    super.initState();
    cargarApi();
  }

  Future<void> cargarApi() async {
    await ApiConexion.apiConexion();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Aplicación contactos',
          style: TextStyle(color: Colors.white),
        ),
        leading: Icon(Icons.circle, color: ApiConexion.estadoColor),
        backgroundColor: const Color.fromARGB(255, 100, 98, 98),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Column(
              children: [
                ApiConexion.estadoColor == Colors.green
                    ? ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/api');
                        },
                        child: Text(
                          'Mostrar los contactos',
                          style: TextStyle(color: Colors.black),
                        ),
                      )
                    : Container(
                        decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(color: Colors.red)),
                        ),
                        child: Text('Error de conexion con la api'),
                      ),
                // Image.asset("fondo.png")
              ],
            ),
          ),
        ],
      ),
    );
  }
}
