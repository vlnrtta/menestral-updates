import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:menestral/constants/app_colors.dart';
import 'package:menestral/constants/app_fontsize.dart';
import 'package:menestral/constants/loading_screen.dart';
import 'package:menestral/controllers/controller.dart';
import 'package:menestral/models/ordenTrabajo.dart';

class OrdenTrabajoNueva extends StatefulWidget {
  const OrdenTrabajoNueva({super.key});

  @override
  State<OrdenTrabajoNueva> createState() => _OrdenTrabajoNuevaState();
}

class _OrdenTrabajoNuevaState extends State<OrdenTrabajoNueva> {
  late Controller con;
  var loading = true.obs;
  late List<Cliente> clientes;
  Cliente? clienteSeleccionado;
  TextEditingController clienteSeleccionadoController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    con = Get.put(Controller());
    loading.value = false;
    clientes = con.clientesJson.map((e) => Cliente.fromJson(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 1100;
    dynamic semantics = isWide ? AppColors.darkSemantics : AppColors.semantics;

    return loading.value
    ? LoadingScreen()
    : GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              color: isWide ? AppColors.gray.c950 : const Color(0xFFF2F2F2),
            ),
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Nueva Orden de Trabajo",
                          style: TextStyle(
                            fontSize: Fontsize.h2,
                            fontWeight: FontWeight.bold,
                            color: semantics.text.body
                          ),
                        ),
                        if(clienteSeleccionado != null)
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              clienteSeleccionado = null;
                              clienteSeleccionadoController.text = "";
                            });
                          },
                          child: Icon(
                            CupertinoIcons.delete,
                            color: semantics.text.error
                          )
                        )
                      ],
                    ),
                
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isWide ? AppColors.gray.c900 : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: isWide ? AppColors.gray.c700 : Colors.black12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Cliente",
                                  style: TextStyle(
                                    fontSize: Fontsize.h2,
                                    fontWeight: FontWeight.bold,
                                    color: semantics.text.body,
                                  ),                        
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.add,
                                      size: 16,
                                      color: semantics.text.information,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      "Nuevo",
                                      style: TextStyle(
                                        fontSize: Fontsize.body,
                                        fontWeight: FontWeight.bold,
                                        color: semantics.text.information,
                                      ),                        
                                    ),
                                  ],
                                ),
                              ],
                            ),                      
                          ),
      
                          Autocomplete<Cliente>(
                            displayStringForOption: (Cliente option) => option.nombre,
                            optionsBuilder: (TextEditingValue textEditingValue) {
                              if (textEditingValue.text == '') {
                                return clientes;
                              }
                              return clientes.where((Cliente cliente) {
                                return cliente.nombre
                                    .toLowerCase()
                                    .contains(textEditingValue.text.toLowerCase());
                              });
                            },
                            onSelected: (Cliente selection) {
                              clienteSeleccionado = selection;
                            },
                            fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
                              return TextFormField(
                                controller: controller,
                                focusNode: focusNode,
                                decoration: const InputDecoration(
                                  labelText: "Cliente",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(8)),
                                  ),
                                ),
                                validator: (_) => clienteSeleccionado == null ? "Seleccione un cliente" : null,
                              );
                            },
                          ),
      
                          if (clienteSeleccionado != null)
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(top: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Tel: ${clienteSeleccionado!.telefono}"),
                                Text("Dirección: ${clienteSeleccionado!.direccion}"),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ]
                ),
              )
            ),
          ]
        )
      ),
    );
  }
}