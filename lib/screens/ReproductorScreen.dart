import 'package:material_ui/material_ui.dart';

class ReproductorScreen extends StatelessWidget {
  final pelicula;

  const ReproductorScreen(this.pelicula, {super.key});

  static const Color dorado = Color(0xFFD6B15D);
  static const Color oscuro = Color(0xFF080D16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oscuro,

      appBar: AppBar(
        backgroundColor: oscuro,
        foregroundColor: dorado,
        title: Text(
          pelicula['titulo'],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            areaVideo(pelicula),

            controles(),

            informacion(context, pelicula),
          ],
        ),
      ),
    );
  }
}

Widget areaVideo(pelicula) {
  return AspectRatio(
    aspectRatio: 16 / 9,
    child: Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          pelicula['imagen'],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(color: Colors.black);
          },
        ),

        Container(color: Colors.black54),

        Center(
          child: Icon(Icons.play_circle_fill, color: Color(0xFFD6B15D), size: 70),
        ),
      ],
    ),
  );
}

Widget barra(double valor) {
  return Expanded(
    child: Slider(
      value: valor,
      activeColor: Color(0xFFD6B15D),
      inactiveColor: Colors.white24,
      onChanged: (valor) {},
    ),
  );
}

Widget botonControl(IconData icono, Color color, double tamano) {
  return IconButton(
    onPressed: () {},
    icon: Icon(icono, color: color, size: tamano),
  );
}

Widget controles() {
  return Container(
    color: Color(0xFF111827),
    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    child: Column(
      children: [
        Row(
          children: [
            Text(
              "00:00",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            barra(0.3),
            Text(
              "01:50",
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),

        Row(
          children: [
            botonControl(Icons.replay_10, Colors.white, 24),
            botonControl(Icons.play_arrow, Color(0xFFD6B15D), 38),
            botonControl(Icons.pause, Color(0xFFD6B15D), 32),
            botonControl(Icons.forward_10, Colors.white, 24),

            Icon(Icons.volume_up, color: Colors.white),

            barra(0.7),

            menuAjustes(),
          ],
        ),
      ],
    ),
  );
}

Widget menuAjustes() {
  return PopupMenuButton(
    icon: Icon(Icons.settings, color: Colors.white),
    onSelected: (valor) {},
    itemBuilder: (context) => [
      PopupMenuItem(value: "calidad", child: Text("Calidad")),
      PopupMenuItem(value: "velocidad", child: Text("Velocidad")),
      PopupMenuItem(value: "subtitulos", child: Text("Subtítulos")),
    ],
  );
}

Widget dato(IconData icono, String texto) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icono, color: Color(0xFFD6B15D), size: 18),
      SizedBox(width: 5),
      Text(texto, style: TextStyle(color: Colors.white, fontSize: 14)),
    ],
  );
}

Widget informacion(context, pelicula) {
  return Padding(
    padding: EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          pelicula['titulo'],
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 10),

        Row(
          children: [
            dato(Icons.person, pelicula['clasificacion']),
            SizedBox(width: 25),
            dato(Icons.access_time, "${pelicula['duracion']} min"),
          ],
        ),

        SizedBox(height: 15),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: etiquetasGenero(pelicula['generos']),
        ),

        SizedBox(height: 15),

        Text(
          pelicula['sinopsis'],
          style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
        ),

        SizedBox(height: 25),

        SizedBox(
          width: double.infinity,
          height: 55,
          child: OutlinedButton.icon(
            onPressed: () => verTrailer(context, pelicula),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Color(0xFFD6B15D), width: 1.5),
            ),
            icon: logoYoutube(),
            label: Text("Ver tráiler"),
          ),
        ),
      ],
    ),
  );
}

Widget logoYoutube() {
  return Container(
    width: 32,
    height: 22,
    decoration: BoxDecoration(
      color: Colors.red,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Icon(Icons.play_arrow, color: Colors.white, size: 18),
  );
}

List<Widget> etiquetasGenero(List generos) {
  List<Widget> etiquetas = [];

  for (var genero in generos) {
    etiquetas.add(
      Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFFD6B15D)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          genero,
          style: TextStyle(color: Colors.white, fontSize: 13),
        ),
      ),
    );
  }

  return etiquetas;
}

void verTrailer(context, pelicula) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text("Tráiler de ${pelicula['titulo']}"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.smart_display,
              color: const Color.fromARGB(255, 255, 41, 26),
              size: 70,
            ),
            SizedBox(height: 15),
            Text(pelicula['trailerUrl']),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cerrar"),
          ),
        ],
      );
    },
  );
}
