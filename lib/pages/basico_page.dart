import 'dart:ui';

import 'package:material_ui/material_ui.dart';

class BasicoPage extends StatelessWidget {
  const BasicoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            child: Image(
              image: NetworkImage(
                "https://img.magnific.com/vector-gratis/diseno-fondo-concepto-tecnologico-codigo-binario-virtual-futurista_1017-63454.jpg?semt=ais_hybrid&w=740&q=80"
                ),
                height: 250,
                fit: BoxFit.cover,
                ),
            ),
            // seccion titulos
            Container(
              padding:EdgeInsets.symmetric(horizontal: 30,vertical: 20) ,
              child: 
              Row(

                children: [
                  Expanded(
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                      Text('Logo de Flutter',
                      style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 7,),
                      Text('Curso Corto de Aplicaciones Móviles ',
                      style: TextStyle(fontSize: 15, color: Colors.grey),
                      )
                      ],
                      
                    ),
                    ),
              
                  Icon(Icons.star,color: Colors.red,size: 35),
                  Text('41',style: TextStyle(fontSize: 23),)
              
                ],
              ),
            ),
            // seccion iconos 
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:[
                  Column(
                    children: [
                      Icon(Icons.developer_mode ,color: Colors.blue,size: 40),
                      Text('Telefono',style: TextStyle(fontSize: 15, color: Colors.blue),)
                      
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.phone_callback , color: Colors.blue,size: 40),
                      Text('ruta',style: TextStyle(fontSize: 15, color: Colors.blue),)
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.directions , color: Colors.blue,size: 40),
                      Text('ruta',style: TextStyle(fontSize: 15, color: Colors.blue),)
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.system_update_tv_rounded , color: Colors.blue,size: 40),
                      Text('Compartir', style: TextStyle(fontSize: 15, color: Colors.blue),)
                    ],
              
                  )
              ],  
            ),
            //SEccion de  parafos 
            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 41),
              child: Text('Labore nulla eiusmod ullamco labore excepteur excepteur eu esse ea. Consectetur ea veniam culpa id. Fugiat et ea culpa enim laborum nostrud. Nostrud qui consectetur aliquip voluptate. Eiusmod ullamco elit est laboris non elit ipsum dolore esse mollit. Ex irure ut exercitation Lorem duis consequat amet eu.',
              textAlign: TextAlign.justify)
              
            )  
        

        ],),
    );
  }
}