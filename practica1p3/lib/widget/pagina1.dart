import 'package:flutter/material.dart';
import 'package:practica1p3/widget/pagina2.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Pagina1> {
  final _llave = GlobalKey<FormState>();
  final TextEditingController nombre = TextEditingController();
  final TextEditingController apellidos = TextEditingController();

  void validar() {
    String non = nombre.text;
    String ape = apellidos.text;
    String cadena = non + " - " + ape;

    if (_llave.currentState?.validate() ?? false) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Pagina3(cadena: cadena)),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Error')));
    }
  }

  String? _Vnombre(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un nombre';
    }
    String letra = value[0];
    if (letra == value[0].toUpperCase()) {
      final nom = RegExp(r'^[a-z]*$');
      String letras = value.substring(1, value.length);
      print(letras);
      if (!nom.hasMatch(letras)) {
        return 'Error solo minusculas';
      } else {
        return 'La primer letra debe ser mayuscula';
      }
    }
  }

  String? vApellidos(String? value) {
    if (value == null || value.isEmpty) {
      return 'Escribe un apellido';
    }
    String letra = value[0];
    if (letra == value[0].toUpperCase()) {
      final nom = RegExp(r'^[a-z]*$');
      String letras = value.substring(1);
      if (!nom.hasMatch(letras)) {
        return 'Error solo minusculas';
      } else {
        return 'La primer letra debe ser mayuscula';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Práctica 1'),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Form(
        key: _llave,
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Card(
                elevation: 15,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: nombre,
                        decoration: InputDecoration(labelText: 'Nombre'),
                        validator: _Vnombre,
                      ),
                      TextFormField(
                        controller: apellidos,
                        decoration: InputDecoration(labelText: 'Apellidos'),
                        validator: vApellidos,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.purpleAccent,
                child: Padding(
                  padding: const EdgeInsets.only(top: 80, bottom: 80),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: validar,
                      child: Text('Aceptar'),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
