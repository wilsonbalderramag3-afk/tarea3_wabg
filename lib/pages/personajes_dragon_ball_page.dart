import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pantallas/models/personaje_model.dart';
import 'package:pantallas/service/personaje_service.dart';

class PersonajesDragonBallPage extends StatefulWidget{
  const PersonajesDragonBallPage({super.key});

  @override
  State<PersonajesDragonBallPage> createState() => _PersonajesDragonBallPageState();
}

class _PersonajesDragonBallPageState extends State<PersonajesDragonBallPage> {

  final PersonajeService  _service= PersonajeService();
  late Box<Map> _cajaFavoritos;
  List<PersonajeModel> _personajes = [];
  bool _cargando = true;

  Future<void> _inicializar() async{
    await Hive.initFlutter();
    _cajaFavoritos = await Hive.openBox('personajes_favoritos');
    _obtenerPersonajes();
    
  }

  Future<void> _obtenerPersonajes() async {
    try {
      final resultado = await _service.ObtenerPersonajes();
      setState(() {});
        _personajes = resultado;
        _cargando = false;
      
    } catch (e) {
      print('Error al obtener los personajes: $e');
      setState(() {
        ()=> _cargando = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _inicializar();
  }

bool _esFavorito(int id) {
    return _cajaFavoritos.containsKey(id);
  }

  Future<void> _cambiarFavorito(PersonajeModel personaje) async {
    if (_esFavorito(personaje.id)) {
      await _cajaFavoritos.delete(personaje.id);
    } else {
      await _cajaFavoritos.put(personaje.id, personaje.toJson());
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    
    if (_cargando) {
      return const Center(child: CircularProgressIndicator());
    }
    
    final favoritos = _cajaFavoritos.values.map(
      (personaje) => PersonajeModel.fromJson(Map<String, dynamic>.from(personaje))).toList();
    return DefaultTabController(
      length: 2 ,
      child: Scaffold(
    appBar: AppBar(
      title: const Text('Dragon Ball'),
      bottom: const TabBar(
        tabs: [
          Tab(text: 'Personajes'),
          Tab(text: 'Favoritos'),
        ],  
      ),
    ),
    body: TabBarView(
      children: [
        _listaPersonajes(_personajes),
        _listaPersonajes(favoritos),
      ],
      ),
      ),
    );
  }

Widget _listaPersonajes(List<PersonajeModel> personajes) {
  return ListView.builder(
    itemCount: personajes.length,
    itemBuilder: (context,index){
      final personaje = personajes[index];
      final favorito = _esFavorito(personaje.id);

      return ListTile(
        leading: Image.network(personaje.image, width: 50),
        title: Text(personaje.name),
        subtitle: Text(personaje.race),
        trailing: IconButton(
          onPressed: () => _cambiarFavorito(personaje),
          icon: Icon(
            favorito ? Icons.favorite : Icons.favorite_border,
            color: favorito ? Colors.red:Colors.grey,
          )),
      );
    },
  );

}

}

