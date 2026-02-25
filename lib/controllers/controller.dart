// ignore_for_file: avoid_print, use_build_context_synchronously
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Controller extends GetConnect {
  BuildContext? context;
  late String url;
  late String storageKey;
  final box = GetStorage();
  final version = "FacMed V. FEB10-1818";

  Controller() {
    url = kIsWeb ? "https://amicos.com.ar:3073" : "http://amicos.com.ar:3072";
  }
  
  
  // COMUNES
  void irA(BuildContext context, Widget page) {
    Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          final tween = Tween(begin: begin, end: end)
              .chain(CurveTween(curve: Curves.easeOutCubic));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }
  
  String normalizarMonto(var valor) {
    final formatter = NumberFormat("#,##0.00", "es_AR");
    return formatter.format(valor);
  }

  String normalizarMontoAbreviado(double valor) {
    if (valor >= 1000000) {
      double resultado = valor / 1000000;
      return "${_formatearCompacto(resultado)}M";
    } else if (valor >= 1000) {
      double resultado = valor / 1000;
      return "${_formatearCompacto(resultado)}K";
    } else {
      return valor.toStringAsFixed(0);
    }
  }

  String _formatearCompacto(double numero) {
    if (numero % 1 == 0) {
      return numero.toStringAsFixed(0);
    }
    return numero
        .toStringAsFixed(1)
        .replaceAll('.', ',');
  }

  String capitalizarNombre(String nombre) {
    if (nombre.trim().isEmpty) return '';

    return nombre
      .trim()
      .split(RegExp(r'\s+'))
      .map((palabra) {
        if (palabra.isEmpty) return '';
        return palabra[0].toUpperCase() + palabra.substring(1).toLowerCase();
      })
      .join(' ');
  }
  
  String capitalizar(String texto) {
    if (texto.isEmpty) return '';
    return texto[0].toUpperCase() + texto.substring(1).toLowerCase();
  }

  String saludoSegunHora() {
    final hora = DateTime.now().hour;

    if (hora >= 6 && hora < 12) {
      return 'Buenos Días';
    } else if (hora >= 12 && hora < 20) {
      return 'Buenas Tardes';
    } else {
      return 'Buenas Noches';
    }
  }
  
  String formatearFechayDia(String isoString) {
    final fechaOriginal = DateTime.parse(isoString).toLocal();
    final ahora = DateTime.now();
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);
    final fecha = fechaOriginal.add(const Duration(hours: 3));
    final fechaDia = DateTime(fecha.year, fecha.month, fecha.day);
    final diferencia = hoy.difference(fechaDia).inDays;

    if (diferencia == 0) {
      return "Hoy";
    }

    if (diferencia == 1) {
      return "Ayer";
    }

    const meses = [
      "ene", "feb", "mar", "abr", "may", "jun",
      "jul", "ago", "sep", "oct", "nov", "dic"
    ];

    final dia = fecha.day;
    final mes = meses[fecha.month - 1];

    return "$dia $mes ${fecha.year}";
  }
  // FIN COMUNES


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

  final List<Map<String, dynamic>> clientesJson = [
    {
      "nombre": "Juan Pérez",
      "telefono": "+54 9 11 3456 7890",
      "direccion": "Av. Rivadavia 1234, CABA"
    },
    {
      "nombre": "María Gómez",
      "telefono": "+54 9 351 456 7890",
      "direccion": "Bv. San Juan 456, Córdoba"
    },
    {
      "nombre": "Carlos López",
      "telefono": "+54 9 3571 123456",
      "direccion": "Almafuerte, Córdoba"
    },
  ];



}