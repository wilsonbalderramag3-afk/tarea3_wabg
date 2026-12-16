import 'package:material_ui/material_ui.dart';
import 'package:pantallas/service/device_info_service.dart';


class DeviceInfoPage extends StatefulWidget {
  const DeviceInfoPage({super.key});

  @override
  State<DeviceInfoPage> createState() => _DeviceInfoPageState();
}

class _DeviceInfoPageState extends State<DeviceInfoPage> {
  final DeviceInfoService _deviceInfoService = DeviceInfoService();
  late  Future<Map<String, dynamic>> _informacion ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _informacion = _deviceInfoService.obtenerInformacion();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Dispositivo')),
      body: FutureBuilder(
        future: _informacion, 
        builder: (context,snapshot){
          if(snapshot.hasError){
          return Center( child: Text('Error: ${snapshot.error}'),);}
          final datos = snapshot.data;
          if(datos == null || datos.isEmpty){
          return const Center( child: Text('sin informacion '),);}
          return _contenido(datos);
          }
    )
    );
  }
}
Widget _contenido ( Map<String, dynamic> datos){
  return  ListView(
        children: [
          Center(
            child: Image.asset(
              'assets/device.jpg',
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 12),
          const Center(
            child: Text(
              'Información del Dispositivo',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 6),
          const Center(
            child: Text(
              'Características Técnicas  de tu Equipo',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
          ),
          SizedBox(height: 20),
          const Text(
            'Detalles Generales ',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            childAspectRatio: 1.45,
            shrinkWrap: true,
            children: [
              _tarjeta('Fabricante', datos['manufacturer'], Icons.business),
              _tarjeta('Modelo', datos['model'], Icons.smartphone),
              _tarjeta('Marca', datos['brand'] , Icons.business),
              _tarjeta('Dispositivo', datos['device'], Icons.business),
              _tarjeta('Android', datos['version']['release'], Icons.business),
              _tarjeta('SDK', datos['version']['sdkInt'].toString(), Icons.business)
            ],
          )
        ],
      );
}

Widget _tarjeta (String titulo, String valor , IconData icono){
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),

    ),
    child: Column(
      children: [
        Icon(icono, color: Colors.blue, size: 25),
        SizedBox(height: 4),
        Text(titulo,
        style: TextStyle(fontSize: 12, color: Colors.grey)
        ),
        SizedBox(height: 4),
        Text(valor,style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold))
      ],
    ),
  );
}