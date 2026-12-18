
import 'package:material_ui/material_ui.dart';

import '../Usuario.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  static const Color dorado = Color(0xFFD6B15D);
  static const Color oscuro = Color(0xFF080D16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oscuro,

      appBar: AppBar(
        backgroundColor: oscuro,
        foregroundColor: dorado,
        title: Text("Registro"),
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(30),

          child: Column(
            children: [

              Icon(
                Icons.person_add_alt_1,
                color: dorado,
                size: 80,
              ),

              SizedBox(height: 20),

              Text(
                "Crear cuenta",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 30),

              inputNombre(),

              SizedBox(height: 20),

              inputEdad(),

              SizedBox(height: 20),

              inputCorreo(),

              SizedBox(height: 20),

              inputContrasenia(),

              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: FilledButton(
                  onPressed: () => registrar(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: dorado,
                    foregroundColor: oscuro,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text("Registrarse"),
                ),
              ),

              SizedBox(height: 15),

              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/login');
                },
                child: Text(
                  "¿Ya tienes cuenta? Inicia sesión",
                  style: TextStyle(color: Colors.white70),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

//Controladores
TextEditingController _nombre = TextEditingController();
TextEditingController _edad = TextEditingController();
TextEditingController _correo = TextEditingController();
TextEditingController _contrasenia = TextEditingController();
ValueNotifier<bool> _mostrarContrasenia = ValueNotifier(false);


Widget inputNombre() {
  return TextField(
    controller: _nombre,
    style: TextStyle(color: Colors.white),
    decoration: InputDecoration(
      labelText: "Nombre",
      labelStyle: TextStyle(color: Color(0xFFD6B15D)),
      prefixIcon: Icon(Icons.person, color: Color(0xFFD6B15D)),
      border: OutlineInputBorder(),
    ),
  );
}

Widget inputEdad() {
  return TextField(
    controller: _edad,
    keyboardType: TextInputType.number,
    style: TextStyle(color: Colors.white),
    decoration: InputDecoration(
      labelText: "Edad",
      labelStyle: TextStyle(color: Color(0xFFD6B15D)),
      prefixIcon: Icon(Icons.calendar_today, color: Color(0xFFD6B15D)),
      border: OutlineInputBorder(),
    ),
  );
}

Widget inputCorreo() {
  return TextField(
    controller: _correo,
    keyboardType: TextInputType.emailAddress,
    style: TextStyle(color: Colors.white),
    decoration: InputDecoration(
      labelText: "Correo electrónico",
      labelStyle: TextStyle(color: Color(0xFFD6B15D)),
      prefixIcon: Icon(Icons.email, color: Color(0xFFD6B15D)),
      border: OutlineInputBorder(),
    ),
  );
}

Widget inputContrasenia() {
  return ValueListenableBuilder<bool>(
    valueListenable: _mostrarContrasenia,

    builder: (context, mostrar, child) {
      return TextField(
        controller: _contrasenia,
        obscureText: !mostrar,
        style: TextStyle(color: Colors.white),

        decoration: InputDecoration(
          labelText: "Contraseña",
          labelStyle: TextStyle(color: Color(0xFFD6B15D)),
          prefixIcon: Icon(Icons.lock, color: Color(0xFFD6B15D)),

          suffixIcon: IconButton(
            onPressed: () {
              _mostrarContrasenia.value = !_mostrarContrasenia.value;
            },
            icon: Icon(
              mostrar ? Icons.visibility_off : Icons.visibility,
              color: Color(0xFFD6B15D),
            ),
          ),

          border: OutlineInputBorder(),
        ),
      );
    },
  );
}

//Función para registrar usuarios
void registrar(context) {

  int? edad = int.tryParse(_edad.text);

  if (_nombre.text.isEmpty ||
      _edad.text.isEmpty ||
      _correo.text.isEmpty ||
      _contrasenia.text.isEmpty) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Completa todos los campos")),
    );

  } else if (edad == null || edad <= 0) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Ingresa una edad válida")),
    );

  } else {

    bool existe = false;

    for (var usuario in usuarios) {

      if (usuario.correo.toLowerCase() == _correo.text.trim().toLowerCase()) {
        existe = true;
      }
    }

    if (existe) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Este correo ya está registrado")),
      );

    } else {

      usuarios.add(
        Usuario(
          _nombre.text,
          edad,
          _correo.text,
          _contrasenia.text,
        ),
      );

      _nombre.clear();
      _edad.clear();
      _correo.clear();
      _contrasenia.clear();

      _mostrarContrasenia.value = false;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Registro exitoso")),
      );

      Navigator.pushReplacementNamed(context, '/login');
    }
  }
}