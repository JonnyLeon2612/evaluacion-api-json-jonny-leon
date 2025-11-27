import 'dart:convert';
import 'package:http/http.dart' as http;
import '../modelos/usuario.dart';
import '../modelos/publicacion.dart';

class ServicioApi {
  final String urlBase = 'https://jsonplaceholder.typicode.com';

  Future<List<Usuario>> obtenerUsuarios() async {
    final respuesta = await http.get(Uri.parse('$urlBase/users'));

    if (respuesta.statusCode == 200) {
      List<dynamic> cuerpo = jsonDecode(respuesta.body);
      return cuerpo.map((item) => Usuario.desdeJson(item)).toList();
    } else {
      throw Exception('Falló la carga de usuarios');
    }
  }

  Future<List<Publicacion>> obtenerPublicacionesPorUsuario(int idUsuario) async {
    final respuesta = await http.get(Uri.parse('$urlBase/posts?userId=$idUsuario'));

    if (respuesta.statusCode == 200) {
      List<dynamic> cuerpo = jsonDecode(respuesta.body);
      return cuerpo.map((item) => Publicacion.desdeJson(item)).toList();
    } else {
      throw Exception('No se pudieron cargar las publicaciones');
    }
  }
}