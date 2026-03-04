import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiConexion {
  static Color estadoColor = Colors.red;
  static Future<List<Map<String, dynamic>>> apiConexion() async {
    final url = Uri.parse("http://10.4.58.140:8000/api/contactos");
    try {
      final respuesta = await http.get(url);
      if (respuesta.statusCode == 200) {
        print(respuesta.body);
        final List<dynamic> datos = jsonDecode(respuesta.body);
        estadoColor = Colors.green;
        return datos.cast<Map<String, dynamic>>();
      } else {
        estadoColor = Colors.red;
        return [
          {"mensaje": "error"},
        ];
      }
    } catch (e) {
      estadoColor = Colors.red;
      return [
        {"mensaje": "error"},
      ];
    }
  }
}
