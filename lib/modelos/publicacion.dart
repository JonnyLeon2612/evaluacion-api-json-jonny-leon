class Publicacion {
  final int id;
  final int idUsuario; 
  final String titulo; 
  final String contenido; 

  Publicacion({
    required this.id,
    required this.idUsuario,
    required this.titulo,
    required this.contenido,
  });

  factory Publicacion.desdeJson(Map<String, dynamic> json) {
    return Publicacion(
      id: json['id'],
      idUsuario: json['userId'],
      titulo: json['title'],
      contenido: json['body'],
    );
  }
}