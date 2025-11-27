import 'package:flutter/material.dart';
import '../modelos/usuario.dart';
import '../modelos/publicacion.dart';
import '../servicios/servicio_api.dart';
import 'detalle_publicacion.dart';

class PantallaListaPublicaciones extends StatefulWidget {
  final Usuario usuario;

  const PantallaListaPublicaciones({super.key, required this.usuario});

  @override
  State<PantallaListaPublicaciones> createState() => _EstadoListaPublicaciones();
}

class _EstadoListaPublicaciones extends State<PantallaListaPublicaciones> {
  late Future<List<Publicacion>> futuroPublicaciones;
  final ServicioApi miServicio = ServicioApi();

  @override
  void initState() {
    super.initState();

    futuroPublicaciones = miServicio.obtenerPublicacionesPorUsuario(widget.usuario.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Publicaciones de ${widget.usuario.nombre}'),
      ),
      body: FutureBuilder<List<Publicacion>>(
        future: futuroPublicaciones,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } 
          else if (snapshot.hasError) {
            return Center(child: Text('Mosca, hubo un error: ${snapshot.error}'));
          } 

          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('no ha publicado nada.'));
          }


          return ListView.separated(
            itemCount: snapshot.data!.length,
            separatorBuilder: (ctx, i) => const Divider(),
            itemBuilder: (context, index) {
              Publicacion publicacion = snapshot.data![index];
              return ListTile(
                leading: const Icon(Icons.article, color: Colors.blue),
                title: Text(
                  publicacion.titulo,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  publicacion.contenido,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PantallaDetallePublicacion(publicacion: publicacion),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}