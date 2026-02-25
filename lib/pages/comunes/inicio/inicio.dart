import 'package:flutter/cupertino.dart';
import 'package:menestral/constants/action_bottom_sheet.dart';
import 'package:menestral/constants/app_colors.dart';
import 'package:menestral/constants/app_fontsize.dart';
import 'package:menestral/constants/badge.dart';
import 'package:menestral/constants/cellIcon.dart';
import 'package:menestral/constants/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:menestral/constants/solid_button.dart';
import 'package:menestral/constants/subtle_button.dart';
import 'package:menestral/controllers/controller.dart';
import 'package:get/get.dart';
import 'package:menestral/models/ordenTrabajo.dart';
import 'package:menestral/pages/ordenTrabajo/orden_trabajo_detalle.dart';
import 'dart:async';


class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  late Controller con;
  var loading = true.obs;
  List<OrdenTrabajo> ordenesTrabajo = [];
  late Timer _timer;


  final List<Map<String, dynamic>> ordenesPendientes = [
    {
      "id": 1,
      "cliente": {
        "nombre": "Juan Pérez",
        "telefono": "+54 9 11 3456 7890",
        "direccion": "Av. Rivadavia 1234, CABA"
      },
      "trabajo": "Mesa de comedor de roble macizo",
      "descripcion": "Mesa rectangular 2m x 1m con acabado laqueado mate",
      "estado": "pendiente",
      "fechas": {
        "creacion": "2026-02-10",
        "inicio_estimada": "2026-02-25",
        "entrega_estimada": "2026-03-05"
      },
      "tiempos": {
        "horas_estimadas": 18,
        "horas_trabajadas": 0,
        "cronometro": {
          "estado": "pausado",
          "inicio_actual": null,
          "segundos_acumulados": 0
        }
      },
      "costos": {
        "materiales": 185000.00,
        "mano_obra": 120000.00,
        "otros": 15000,
        "total_estimado": 320000.00
      },
      "materiales": [
        {"nombre": "Madera roble", "cantidad": "12 tablas"},
        {"nombre": "Laca poliuretánica", "cantidad": "2 litros"},
        {"nombre": "Tornillos y herrajes", "cantidad": "1 pack"}
      ],
      "prioridad": "alta"
    },
    {
      "id": 2,
      "cliente": {
        "nombre": "María González",
        "telefono": "+54 9 11 9988 7766",
        "direccion": "La Plata, Buenos Aires"
      },
      "trabajo": "Placard empotrado",
      "descripcion": "Placard 3 puertas corredizas en melamina blanca",
      "estado": "iniciada",
      "fechas": {
        "creacion": "2026-02-12",
        "inicio_estimada": "2026-02-28",
        "entrega_estimada": "2026-03-10"
      },
      "tiempos": {
        "horas_estimadas": 24,
        "horas_trabajadas": 0,
        "cronometro": {
          "estado": "corriendo",
          "inicio_actual": "2026-02-20T14:30:00Z",
          "segundos_acumulados": 3600
        }
      },
      "costos": {
        "materiales": 240000.00,
        "mano_obra": 150000.00,
        "otros": 20000.00,
        "total_estimado": 410000.00
      },
      "materiales": [
        {"nombre": "Placas melamina blanca", "cantidad": "5"},
        {"nombre": "Rieles aluminio", "cantidad": "2"},
        {"nombre": "Tiradores", "cantidad": "3"}
      ],
      "prioridad": "media"
    },
    {
      "id": 3,
      "cliente": {
        "nombre": "Carlos Fernández",
        "telefono": "+54 9 223 4455 6677",
        "direccion": "Mar del Plata, Buenos Aires"
      },
      "trabajo": "Escritorio a medida",
      "descripcion": "Escritorio en L con cajonera incorporada",
      "estado": "terminada",
      "fechas": {
        "creacion": "2026-02-15",
        "inicio_estimada": "2026-03-01",
        "entrega_estimada": "2026-03-08"
      },
      "tiempos": {
        "horas_estimadas": 16,
        "horas_trabajadas": 16,
        "cronometro": {
          "estado": "finalizado",
          "inicio_actual": null,
          "segundos_acumulados": 57600
        }
      },
      "costos": {
        "materiales": 150000.00,
        "mano_obra": 100000.00,
        "otros": 10000.00,
        "total_estimado": 260000.00
      },
      "materiales": [
        {"nombre": "MDF 18mm", "cantidad": "4 placas"},
        {"nombre": "Correderas metálicas", "cantidad": "3 pares"},
        {"nombre": "Patas metálicas", "cantidad": "4"}
      ],
      "prioridad": "baja"
    },
    {
      "id": 4,
      "cliente": {
        "nombre": "Juan Brussa",
        "telefono": "+61 415 052 904",
        "direccion": "Almafuerte, Córdoba"
      },
      "trabajo": "Estante",
      "descripcion": "Estante flotante melamina",
      "estado": "entregado",
      "fechas": {
        "creacion": "2026-02-15",
        "inicio_estimada": "2026-03-01",
        "entrega_estimada": "2026-03-08"
      },
      "tiempos": {
        "horas_estimadas": 4,
        "horas_trabajadas": 4,
        "cronometro": {
          "estado": "finalizado",
          "inicio_actual": null,
          "segundos_acumulados": 14400
        }
      },
      "costos": {
        "materiales": 150000.00,
        "mano_obra": 100000.00,
        "otros": 10000.00,
        "total_estimado": 20000.00
      },
      "materiales": [
        {"nombre": "MDF 18mm", "cantidad": "4 placas"},
        {"nombre": "Correderas metálicas", "cantidad": "3 pares"},
        {"nombre": "Patas metálicas", "cantidad": "4"}
      ],
      "prioridad": "baja"
    }
  ];

  @override
  void initState() {
    super.initState();
    con = Get.put(Controller());
    ordenesTrabajo = con.ordenesPendientes.map((ot) => OrdenTrabajo.fromJson(ot)).toList();
    
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {});
    });
    
    loading.value = false;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Future<void> _toggleCronometro(OrdenTrabajo orden) async {
    final cron = orden.tiempos.cronometro;

    setState(() {
      loading.value = true;
    });

    if (cron.estado == "corriendo" && cron.inicioActual != null) {
      // PAUSAR
      final inicio = DateTime.parse(cron.inicioActual!);
      final transcurrido = DateTime.now().difference(inicio).inSeconds;

      cron.segundosAcumulados += transcurrido;
      cron.inicioActual = null;
      cron.estado = "pausado";
    } else {
      // REANUDAR
      cron.inicioActual = DateTime.now().toUtc().toIso8601String();
      cron.estado = "corriendo";
    }

    await _guardarEnBaseSimulada(orden);

    setState(() {
      loading.value = false;
    });
  }

  Future<void> _guardarEnBaseSimulada(OrdenTrabajo orden) async {
    await Future.delayed(const Duration(seconds: 1));

    final index = ordenesPendientes.indexWhere((o) => o["id"] == orden.id);

    if (index != -1) {
      ordenesPendientes[index] = orden.toJson();
    }
  }

  Duration _obtenerDuracion(OrdenTrabajo ot) {
    final cron = ot.tiempos.cronometro;

    int acumulado = cron.segundosAcumulados;

    if (cron.estado == "corriendo" && cron.inicioActual != null) {
      final inicio = DateTime.parse(cron.inicioActual!);
      acumulado += DateTime.now().difference(inicio).inSeconds;
    }

    return Duration(seconds: acumulado);
  }

  String _formatearDuracion(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inHours)}:${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}";
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 1100;
    final semantics = isWide ? AppColors.darkSemantics : AppColors.semantics;
    
    return loading.value
    ? LoadingScreen()
    : Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              color: isWide ? AppColors.gray.c950 : const Color(0xFFF2F2F2),
            ),
        
            SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),
                  if (isWide)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _listaOrdenesTrabajoPendientes(isWide, semantics),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _listaOrdenesTrabajoTerminadas(isWide, semantics),
                          ),
                        ],
                      ),
                    )
                  else
                    Column(
                      children: [
                        _listaOrdenesTrabajoPendientes(isWide, semantics),
                        _listaOrdenesTrabajoTerminadas(isWide, semantics),
                      ],
                    ),
                ],
              ),
            ),
            _buildAnimatedHeader(isWide),
          ]
        ),
      ),
    );
  }

  Widget _listaOrdenesTrabajoPendientes(bool isWide, dynamic semantics) {
    final pendientes = ordenesTrabajo
      .where((o) => o.estado == "pendiente" || o.estado == "iniciada")
      .toList();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16, left: 10, right: 10),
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
            child: Text(
              "Pendientes",
              style: TextStyle(
                fontSize: Fontsize.h2,
                fontWeight: FontWeight.bold,
                color: semantics.text.body,
              ),
            ),
          ),
    
          ...[
            for (int i = 0; i < pendientes.length; i++) ...[
              Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    if (pendientes[i].estado != "pendiente") {
                      _opcionesOrdenIniciada(pendientes[i]);
                    } else {
                      con.irA(context, OrdenTrabajoDetalle(ordenTrabajo: pendientes[i]));
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: isWide ? 300 : MediaQuery.sizeOf(context).width * 0.4,
                              child: Text(
                                con.capitalizarNombre(pendientes[i].cliente.nombre),
                                style: TextStyle(
                                  color: semantics.text.secondary,
                                  fontSize: Fontsize.body,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                            const Spacer(),
                            AppBadge(
                              text: pendientes[i].estado == "iniciada" ? con.capitalizar(pendientes[i].tiempos.cronometro.estado) : con.capitalizar(pendientes[i].estado),
                              type: pendientes[i].estado == "pendiente"
                              ? AppBadgeType.warning
                              : AppBadgeType.action,
                            ),
                            if (pendientes[i].estado != "pendiente")
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: SizedBox(
                                width: 65,
                                child: Text(
                                  _formatearDuracion(_obtenerDuracion(pendientes[i])),
                                  textAlign: TextAlign.end,
                                  style: TextStyle(
                                    color: semantics.text.body
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        Text(
                          pendientes[i].trabajo,
                          style: TextStyle(
                            color: semantics.text.body,
                            fontSize: Fontsize.h3,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Cellicon(
                              icon: Icon(
                                CupertinoIcons.timer,
                                size: 20,
                                color: semantics.text.secondary,
                              ),
                              text: pendientes[i].tiempos.horasEstimadas.toString(),
                              width: 40
                            ),
                            Cellicon(
                              icon: Icon(
                                CupertinoIcons.exclamationmark_triangle,
                                size: 20,
                                color: pendientes[i].prioridad.toLowerCase() == "alta"
                                  ? semantics.text.error
                                  : pendientes[i].prioridad.toLowerCase() == "media"
                                    ? semantics.text.warning
                                    : semantics.text.secondary,
                              ),
                              text: pendientes[i].prioridad,
                              color: pendientes[i].prioridad.toLowerCase() == "alta"
                                ? semantics.text.error
                                : pendientes[i].prioridad.toLowerCase() == "media"
                                  ? semantics.text.warning
                                  : semantics.text.secondary,
                              width: 50
                            ),
                            Cellicon(
                              icon: Icon(
                                CupertinoIcons.calendar_today,
                                size: 20,
                                color: semantics.text.secondary,
                              ),
                              text: con.formatearFechayDia(pendientes[i].fechas.entregaEstimada),
                              width: 90
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),

              if (i != pendientes.length - 1)
              Divider(
                color: Colors.black12,
              ),
            ]
          ]
        ],
      ),
    );
  }

  Widget _listaOrdenesTrabajoTerminadas(bool isWide, dynamic semantics) {
    final terminadas = ordenesTrabajo
      .where((o) => o.estado == "terminada" || o.estado == "entregado")
      .toList();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16, left: 10, right: 10),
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
              child: Text(
                "Terminadas",
                style: TextStyle(
                  fontSize: Fontsize.h2,
                  fontWeight: FontWeight.bold,
                  color: semantics.text.body,
                ),
              ),
            ),
      
            ...[
              for (int i = 0; i < terminadas.length; i++) ...[
                Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      con.irA(context, OrdenTrabajoDetalle(ordenTrabajo: terminadas[i]));
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                terminadas[i].cliente.nombre,
                                style: TextStyle(
                                  color: semantics.text.secondary,
                                  fontSize: Fontsize.body,
                                ),
                              ),
                              const Spacer(),
                              AppBadge(
                                text: con.capitalizar(terminadas[i].estado),
                                type: terminadas[i].estado == "terminada"
                                  ? AppBadgeType.information
                                  : AppBadgeType.success,
                              )
                            ],
                          ),
                          Text(
                            terminadas[i].trabajo,
                            style: TextStyle(
                              color: semantics.text.body,
                              fontSize: Fontsize.h3,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Cellicon(
                                icon: Icon(
                                  CupertinoIcons.clock,
                                  size: 20,
                                  color: semantics.text.secondary,
                                ),
                                text: terminadas[i].tiempos.horasEstimadas.toString(),
                                width: 20
                              ),
                              Cellicon(
                                icon: Icon(
                                  (terminadas[i].tiempos.horasEstimadas - terminadas[i].tiempos.horasTrabajadas) < 0
                                  ? CupertinoIcons.plus
                                  : CupertinoIcons.minus,
                                  size: 20,
                                  color: (terminadas[i].tiempos.horasEstimadas - terminadas[i].tiempos.horasTrabajadas) < 0
                                  ? semantics.text.error
                                  : semantics.text.success,
                                ),
                                text: (terminadas[i].tiempos.horasEstimadas - terminadas[i].tiempos.horasTrabajadas).toString(),
                                width: 20,
                                color: (terminadas[i].tiempos.horasEstimadas - terminadas[i].tiempos.horasTrabajadas) < 0
                                  ? semantics.text.error
                                  : semantics.text.success,
                              ),
                              Cellicon(
                                icon: Icon(
                                  CupertinoIcons.money_dollar_circle,
                                  size: 20,
                                  color: semantics.text.success,
                                ),
                                text: con.normalizarMontoAbreviado(terminadas[i].costos.totalEstimado),
                                color: semantics.text.success,
                                width: 40
                              ),
                              Cellicon(
                                icon: Icon(
                                  CupertinoIcons.calendar_today,
                                  size: 20,
                                  color: semantics.text.secondary,
                                ),
                                text: con.formatearFechayDia(terminadas[i].fechas.entregaEstimada),
                                width: 90
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),

                if (i != terminadas.length - 1)
                Divider(
                  color: Colors.black12,
                ),
              ]
            ]
          ],
        ),
    );
  }

  Widget _buildAnimatedHeader(bool isWide) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 16, bottom: 0),
      decoration: BoxDecoration(
        color: isWide ? AppColors.gray.c900 : AppColors.semantics.surface.secondary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      height: 80,
      child: Stack(
        children: [
          Positioned(
            left: 16,
            child: Container(
              padding: EdgeInsets.all(8),
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.semantics.surface.secondary,
              ),
              child: Image.asset(
                'assets/images/menestral-logo.jpeg',
                fit: BoxFit.cover,
              ),
            ),
          )
        ],
      ),
    );
  }

  void _opcionesOrdenIniciada(OrdenTrabajo ordenTrabajo) {
    ActionBottomSheet.show(
      context,
      title: Text(
        "Orden de trabajo en curso",
        style: TextStyle(
          color: AppColors.semantics.text.body,
          fontSize: Fontsize.h2,
          fontWeight: FontWeight.bold
        ),
      ),
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: SubtleButton(
                    text: ordenTrabajo.tiempos.cronometro.estado == "corriendo" ? "Pausar" :  "Reanudar",
                    leftIcon: CupertinoIcons.timer,
                    onPressed: () async {
                      Get.back();
                      await _toggleCronometro(ordenTrabajo);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SolidButton(
                    text: "Ver detalle",
                    onPressed: () {
                      Get.back();
                      con.irA(context, OrdenTrabajoDetalle(ordenTrabajo: ordenTrabajo));
                    },
                  ),
                )
              ],
            )
          ],
        ),
      )
    );
  }

}