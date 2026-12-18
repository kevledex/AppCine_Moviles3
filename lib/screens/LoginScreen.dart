import 'package:material_ui/material_ui.dart';

import '../Usuario.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});


  static const Color dorado = Color(0xFFD6B15D);
  static const Color oscuro = Color(0xFF080D16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oscuro,

      appBar: AppBar(
        backgroundColor: oscuro,
        foregroundColor: dorado,
        title: Text("Iniciar sesión"),
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(30),

          child: Column(
            children: [

              Icon(
                Icons.account_circle,
                color: dorado,
                size: 90,
              ),

              SizedBox(height: 20),

              Text(
                "Bienvenido nuevamente",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 35),

              inputCorreoLogin(),

              SizedBox(height: 20),

              inputContraseniaLogin(),

              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: FilledButton(
                  onPressed: () => iniciarSesion(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: dorado,
                    foregroundColor: oscuro,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text("Ingresar"),
                ),
              ),

              SizedBox(height: 15),

              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/registro');
                },
                child: Text(
                  "¿No tienes cuenta? Regístrate",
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

// Controladores
TextEditingController _correoLogin = TextEditingController();
TextEditingController _contraseniaLogin = TextEditingController();
ValueNotifier<bool> _mostrarContraseniaLogin = ValueNotifier(false);


Widget inputCorreoLogin() {
  return TextField(
    controller: _correoLogin,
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

Widget inputContraseniaLogin() {
  return ValueListenableBuilder<bool>(
    valueListenable: _mostrarContraseniaLogin,

    builder: (context, mostrar, child) {
      return TextField(
        controller: _contraseniaLogin,
        obscureText: !mostrar,
        style: TextStyle(color: Colors.white),

        decoration: InputDecoration(
          labelText: "Contraseña",
          labelStyle: TextStyle(color: Color(0xFFD6B15D)),
          prefixIcon: Icon(Icons.lock, color: Color(0xFFD6B15D)),

          suffixIcon: IconButton(
            onPressed: () {
              _mostrarContraseniaLogin.value =
                  !_mostrarContraseniaLogin.value;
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

//Función para iniciar sesión
void iniciarSesion(context) {

  bool encontrado = false;

  if (_correoLogin.text.isEmpty ||
      _contraseniaLogin.text.isEmpty) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Completa todos los campos")),
    );

  } else {

    for (int i = 0; i < usuarios.length; i++) {

      if (usuarios[i].correo.toLowerCase() ==
              _correoLogin.text.trim().toLowerCase() &&
          usuarios[i].contrasenia == _contraseniaLogin.text) {

        encontrado = true;
        break;
      }
    }

    if (encontrado) {

      _correoLogin.clear();
      _contraseniaLogin.clear();

      _mostrarContraseniaLogin.value = false;

      Navigator.pushReplacementNamed(context, '/principal');

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Correo o contraseña incorrectos")),
      );

    }
  }
}