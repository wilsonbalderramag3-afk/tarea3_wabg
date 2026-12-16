import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoService {
   final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();

   Future<Map<String,dynamic>> obtenerInformacion() async {
        final informacion = await _deviceInfoPlugin.deviceInfo;
        return  informacion.data;
   }

}