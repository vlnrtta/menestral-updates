import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:menestral/constants/loading_screen.dart';
import 'package:menestral/controllers/controller.dart';

class OrdenTrabajoEditar extends StatefulWidget {
  const OrdenTrabajoEditar({super.key});

  @override
  State<OrdenTrabajoEditar> createState() => _OrdenTrabajoEditarState();
}

class _OrdenTrabajoEditarState extends State<OrdenTrabajoEditar> {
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
            child: Column(
              
            )
          ),
        ]
      )
    );
  }
}