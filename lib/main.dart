import 'package:material_ui/material_ui.dart';
import 'package:appcine_moviles3/screens/HomeScreen.dart';
import 'package:appcine_moviles3/screens/LoginScreen.dart';
import 'package:appcine_moviles3/screens/CatalogoScreen.dart';
import 'package:appcine_moviles3/screens/RegistroScreen.dart';

void main() {
  runApp(AppNavegador());
}

class AppNavegador extends StatelessWidget {
  const AppNavegador({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "/",

      routes: {
        '/': (context) => HomeScreen(),
        '/login': (context) => LoginScreen(),
        '/registro': (context) => RegistroScreen(),
        '/catalogo': (context) => CatalogoScreen(),
      },
    );
  }
}
