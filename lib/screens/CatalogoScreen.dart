import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'ReproductorScreen.dart';

class CatalogoScreen extends StatelessWidget {
  const CatalogoScreen({super.key});

  static const Color dorado = Color(0xFFD6B15D);
  static const Color oscuro = Color(0xFF080D16);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: oscuro,

      appBar: AppBar(
        backgroundColor: oscuro,
        foregroundColor: dorado,
        leading: Container(),
        leadingWidth: 0,
        titleSpacing: 20,
        title: Text(
          "Catálogo",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/',
              (route) => false,
            ),
            icon: Icon(Icons.logout),
          ),
        ],
      ),

      body: Column(
        children: [
          buscador(),
          Expanded(child: listaCategorias(context)),
        ],
      ),
    );
  }
}

Widget buscador() {
  return Padding(
    padding: EdgeInsets.fromLTRB(20, 5, 20, 15),
    child: TextField(
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: "Buscar películas",
        hintStyle: TextStyle(color: Colors.white54),
        prefixIcon: Icon(Icons.search, color: Color(0xFFD6B15D)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    ),
  );
}

Future<List> leerPeliculas(context) async {
  final jsonString = await DefaultAssetBundle.of(context)
      .loadString("assets/data/peliculas.json");

  return json.decode(jsonString);
}

List<String> obtenerGeneros(List peliculas) {
  List<String> generos = [];

  for (var pelicula in peliculas) {
    for (var genero in pelicula['generos']) {
      if (!generos.contains(genero)) {
        generos.add(genero);
      }
    }
  }

  return generos;
}

List filtrarPorGenero(List peliculas, String genero) {
  List lista = [];

  for (var pelicula in peliculas) {
    if (pelicula['generos'].contains(genero)) {
      lista.add(pelicula);
    }
  }

  return lista;
}

Map buscarPelicula(List peliculas, String titulo) {
  Map encontrada = peliculas[0];

  for (var pelicula in peliculas) {
    if (pelicula['titulo'] == titulo) {
      encontrada = pelicula;
    }
  }

  return encontrada;
}

void abrirReproductor(context, pelicula) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => ReproductorScreen(pelicula)),
  );
}

Widget listaCategorias(context) {
  return FutureBuilder(
    future: leerPeliculas(context),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final data = snapshot.data!;
        final generos = obtenerGeneros(data);

        return ListView.builder(
          padding: EdgeInsets.only(bottom: 20),
          itemCount: generos.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return peliculaDestacada(context, buscarPelicula(data, 'Doomsday'));
            } else {
              return categoria(
                context,
                generos[index - 1],
                filtrarPorGenero(data, generos[index - 1]),
              );
            }
          },
        );
      } else {
        return Center(
          child: CircularProgressIndicator(color: Color(0xFFD6B15D)),
        );
      }
    },
  );
}

Widget peliculaDestacada(context, pelicula) {
  return SizedBox(
    height: 380,
    child: Stack(
      fit: StackFit.expand,
      children: [

        Image.network(
          pelicula['imagen'],
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
          errorBuilder: (context, error, stackTrace) {
            return Container(color: Colors.white12);
          },
        ),

        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromRGBO(8, 13, 22, 0.1),
                Color.fromRGBO(8, 13, 22, 0.6),
                Color.fromRGBO(8, 13, 22, 1),
              ],
            ),
          ),
        ),

        Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "DESTACADA",
                style: TextStyle(
                  color: Color(0xFFD6B15D),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),

              SizedBox(height: 8),

              Text(
                pelicula['titulo'],
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 6),

              Text(
                "${pelicula['generos'][0]}  |  ${pelicula['duracion']} min",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),

              SizedBox(height: 18),

              FilledButton.icon(
                onPressed: () => abrirReproductor(context, pelicula),
                style: FilledButton.styleFrom(
                  backgroundColor: Color(0xFFD6B15D),
                  foregroundColor: Color(0xFF080D16),
                ),
                icon: Icon(Icons.play_arrow),
                label: Text("Reproducir"),
              ),

            ],
          ),
        ),

      ],
    ),
  );
}

Widget categoria(context, String genero, List peliculas) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      Padding(
        padding: EdgeInsets.fromLTRB(20, 25, 20, 12),
        child: Text(
          genero,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      SizedBox(
        height: 230,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 15),
          itemCount: peliculas.length,
          itemBuilder: (context, index) {
            return tarjetaPelicula(context, peliculas[index]);
          },
        ),
      ),

    ],
  );
}

Widget tarjetaPelicula(context, pelicula) {
  return GestureDetector(
    onTap: () => abrirReproductor(context, pelicula),
    child: Container(
      width: 150,
      margin: EdgeInsets.symmetric(horizontal: 5),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [

            Image.network(
              pelicula['imagen'],
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.white12,
                  child: Icon(Icons.movie, color: Colors.white38, size: 50),
                );
              },
            ),

            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color.fromRGBO(8, 13, 22, 0),
                    Color.fromRGBO(8, 13, 22, 0.95),
                  ],
                ),
              ),
            ),

            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [

                  Text(
                    pelicula['titulo'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "${pelicula['duracion']} min",
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    ),
  );
}
