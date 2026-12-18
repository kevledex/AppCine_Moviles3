import 'package:material_ui/material_ui.dart';

class AppPrincipal extends StatelessWidget {
  const AppPrincipal({super.key});

  static const Color dorado = Color(0xFFD6B15D);
  static const Color oscuro = Color(0xFF080D16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oscuro,

      appBar: AppBar(
        backgroundColor: oscuro,
        foregroundColor: dorado,
        title: Text("CineApp"),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                (route) => false,
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.movie_filter,
              color: dorado,
              size: 100,
            ),

            SizedBox(height: 25),

            Text(
              "¡Bienvenido a CineApp!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            Text(
              "Disfruta de tus películas favoritas.",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),

            SizedBox(height: 40),

            FilledButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: dorado,
                foregroundColor: oscuro,
              ),
              child: Text("Cerrar sesión"),
            ),

          ],
        ),
      ),
    );
  }
}
