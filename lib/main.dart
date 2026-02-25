import 'package:menestral/constants/app_colors.dart';
import 'package:menestral/constants/nav_bar.dart';
import 'package:menestral/models/ordenTrabajo.dart';
import 'package:menestral/pages/comunes/login/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:menestral/pages/ordenTrabajo/orden_trabajo_detalle.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
     return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      //initialRoute: '/inicio',
      home: const MainNavigation(),
      getPages: [
        GetPage(name: '/', page: () => const LoginPage()),
        //GetPage(name: '/inicio', page: () => InicioPage()),
        GetPage(name: '/inicio', page: () => MainNavigation()),
        GetPage(name: '/ordenTrabajo', page: () => OrdenTrabajoDetalle(ordenTrabajo: OrdenTrabajo(id: 0, cliente: Cliente(nombre: "", telefono: "", direccion: ""), fechas: Fechas(creacion: "", inicioEstimada: "", entregaEstimada: ""), estado: '', costos: Costos(materiales: 2, manoObra: 0, otros: 0, totalEstimado: 0), trabajo: '', descripcion: '', tiempos: Tiempos(horasEstimadas: 0, horasTrabajadas: 0, cronometro: Cronometro(estado: "", inicioActual: 0, segundosAcumulados: 0)), materiales: [], prioridad: ''))),
      ],
      theme: ThemeData(
        fontFamily: 'Inter',
        primaryColor: const Color.fromARGB(255, 255, 255, 255),
        colorScheme: ColorScheme(
          primary: AppColors.semantics.text.action,
          secondary: const Color.fromARGB(255, 255, 255, 255),
          brightness: Brightness.light,
          onPrimary: const Color.fromARGB(255, 255, 255, 255),
          surface: const Color.fromARGB(255, 255, 255, 255),
          onSurface: const Color.fromARGB(255, 92, 92, 92),
          error: const Color.fromARGB(255, 255, 255, 255),
          onError: const Color.fromARGB(255, 255, 255, 255),
          onSecondary: const Color.fromARGB(255, 255, 255, 255),
        ),
      ),
    );
  }
}
