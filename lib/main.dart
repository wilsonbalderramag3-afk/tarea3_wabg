import 'package:material_ui/material_ui.dart';
import 'package:pantallas/config/constants/enviroment.dart';
import 'package:pantallas/pages/basico_page.dart';
import 'package:pantallas/pages/contador_page.dart';
import 'package:pantallas/pages/device_info_page.dart';
import 'package:pantallas/pages/personajes_dragon_ball_page.dart';

void main() async {
  await Enviroment.initEnviroment();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Diseño Basico',
      initialRoute: 'personajes',
      routes: {
        'basico' : (BuildContext context) => BasicoPage(),
        'contador' : (BuildContext context) => ContadorPage(),
        'info_device' : (BuildContext context) => DeviceInfoPage(),
        'personajes' : (BuildContext context) => PersonajesDragonBallPage(),

      },
    );
  }
}
