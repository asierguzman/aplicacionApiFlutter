import 'package:flutter/material.dart';
import 'package:flutter_application_1/api/api_conexion.dart';

class PantallaApi extends StatefulWidget {
  const PantallaApi({super.key});

  @override
  State<PantallaApi> createState() => _PantallaApiState();
}

class _PantallaApiState extends State<PantallaApi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Lista de contactos',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 100, 98, 98),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: FutureBuilder(
          future: ApiConexion.apiConexion(),
          builder: (context, contactos) {
            if (contactos.connectionState == ConnectionState.waiting) {
               return const CircularProgressIndicator(); 
               }
            return ListView.separated(
            itemBuilder: (context, index) => ListTile(
  leading: Image.network(
    contactos.data![index]['src'],
    width: 60,
    height: 60,
    fit: BoxFit.cover,
  ),
  title: Text(contactos.data![index]['nombre']),
  subtitle: Text(contactos.data![index]['correo']),
),
            separatorBuilder: (_, _) => Divider(),
            itemCount: contactos.data!.length,
          );
          }
        ),
      ),
    );
  }
}
