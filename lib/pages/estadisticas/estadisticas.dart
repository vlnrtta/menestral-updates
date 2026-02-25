import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:menestral/constants/app_colors.dart';
import 'package:menestral/constants/loading_screen.dart';
import 'package:menestral/controllers/controller.dart';

class Estadisticas extends StatefulWidget {
  const Estadisticas({super.key});

  @override
  State<Estadisticas> createState() => _EstadisticasState();
}

class _EstadisticasState extends State<Estadisticas> {
  late Controller con;
  var loading = true.obs;

  @override
  void initState() {
    super.initState();
    con = Get.put(Controller());
    loading.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return loading.value
    ? LoadingScreen()
    : Scaffold(
      body: Stack(
        children: [
          Container(
            color: const Color(0xFFF2F2F2),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Estadísticas Generales",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.semantics.text.body
                    ),
                  ),

                  const SizedBox(height: 16),

                ],
              ),
            ),
          ),
        ]
      )
    );
  }

}