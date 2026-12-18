import 'package:dio/dio.dart';
import 'package:pantallas/config/constants/enviroment.dart';
import 'package:pantallas/models/personaje_model.dart';

class PersonajeService {
  final dio = Dio();

  Future<List<PersonajeModel>> ObtenerPersonajes() async {
    final respuesta = await dio.get('${Enviroment.apiUrl}/characters');
    final List<dynamic> items = respuesta.data['items'];
    return items.map((item) {
      return PersonajeModel.fromJson(item);
    }).toList();
  }
  
}
