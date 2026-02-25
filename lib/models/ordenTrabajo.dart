// To parse this JSON data, do
//
//     final ordenTrabajo = ordenTrabajoFromJson(jsonString);

import 'dart:convert';

OrdenTrabajo ordenTrabajoFromJson(String str) => OrdenTrabajo.fromJson(json.decode(str));

String ordenTrabajoToJson(OrdenTrabajo data) => json.encode(data.toJson());

class OrdenTrabajo {
    int id;
    Cliente cliente;
    String trabajo;
    String descripcion;
    String estado;
    Fechas fechas;
    Tiempos tiempos;
    Costos costos;
    List<Materiale> materiales;
    String prioridad;

    OrdenTrabajo({
        required this.id,
        required this.cliente,
        required this.trabajo,
        required this.descripcion,
        required this.estado,
        required this.fechas,
        required this.tiempos,
        required this.costos,
        required this.materiales,
        required this.prioridad,
    });

    factory OrdenTrabajo.fromJson(Map<String, dynamic> json) => OrdenTrabajo(
        id: json["id"],
        cliente: Cliente.fromJson(json["cliente"]),
        trabajo: json["trabajo"],
        descripcion: json["descripcion"],
        estado: json["estado"],
        fechas: Fechas.fromJson(json["fechas"]),
        tiempos: Tiempos.fromJson(json["tiempos"]),
        costos: Costos.fromJson(json["costos"]),
        materiales: List<Materiale>.from(json["materiales"].map((x) => Materiale.fromJson(x))),
        prioridad: json["prioridad"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "cliente": cliente.toJson(),
        "trabajo": trabajo,
        "descripcion": descripcion,
        "estado": estado,
        "fechas": fechas.toJson(),
        "tiempos": tiempos.toJson(),
        "costos": costos.toJson(),
        "materiales": List<dynamic>.from(materiales.map((x) => x.toJson())),
        "prioridad": prioridad,
    };
}

class Cliente {
    String nombre;
    String telefono;
    String direccion;

    Cliente({
        required this.nombre,
        required this.telefono,
        required this.direccion,
    });

    factory Cliente.fromJson(Map<String, dynamic> json) => Cliente(
        nombre: json["nombre"],
        telefono: json["telefono"],
        direccion: json["direccion"],
    );

    Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "telefono": telefono,
        "direccion": direccion,
    };
}

class Costos {
    var materiales;
    var manoObra;
    var otros;
    var totalEstimado;

    Costos({
        required this.materiales,
        required this.manoObra,
        required this.otros,
        required this.totalEstimado,
    });

    factory Costos.fromJson(Map<String, dynamic> json) => Costos(
        materiales: json["materiales"],
        manoObra: json["mano_obra"],
        otros: json["otros"],
        totalEstimado: json["total_estimado"],
    );

    Map<String, dynamic> toJson() => {
        "materiales": materiales,
        "mano_obra": manoObra,
        "otros": otros,
        "total_estimado": totalEstimado,
    };
}

class Fechas {
    String creacion;
    String inicioEstimada;
    String entregaEstimada;

    Fechas({
        required this.creacion,
        required this.inicioEstimada,
        required this.entregaEstimada,
    });

    factory Fechas.fromJson(Map<String, dynamic> json) => Fechas(
        creacion: json["creacion"],
        inicioEstimada: json["inicio_estimada"],
        entregaEstimada: json["entrega_estimada"],
    );

    Map<String, dynamic> toJson() => {
        "creacion": creacion,
        "inicio_estimada": inicioEstimada,
        "entrega_estimada": entregaEstimada,
    };
}

class Materiale {
    String nombre;
    String cantidad;

    Materiale({
        required this.nombre,
        required this.cantidad,
    });

    factory Materiale.fromJson(Map<String, dynamic> json) => Materiale(
        nombre: json["nombre"],
        cantidad: json["cantidad"],
    );

    Map<String, dynamic> toJson() => {
        "nombre": nombre,
        "cantidad": cantidad,
    };
}

class Tiempos {
    int horasEstimadas;
    int horasTrabajadas;
    Cronometro cronometro;

    Tiempos({
        required this.horasEstimadas,
        required this.horasTrabajadas,
        required this.cronometro,
    });

    factory Tiempos.fromJson(Map<String, dynamic> json) => Tiempos(
        horasEstimadas: json["horas_estimadas"],
        horasTrabajadas: json["horas_trabajadas"],
        cronometro: Cronometro.fromJson(json["cronometro"]),
    );

    Map<String, dynamic> toJson() => {
        "horas_estimadas": horasEstimadas,
        "horas_trabajadas": horasTrabajadas,
        "cronometro": cronometro.toJson(),
    };
}

class Cronometro {
    String estado;
    dynamic inicioActual;
    int segundosAcumulados;

    Cronometro({
        required this.estado,
        required this.inicioActual,
        required this.segundosAcumulados,
    });

    factory Cronometro.fromJson(Map<String, dynamic> json) => Cronometro(
        estado: json["estado"],
        inicioActual: json["inicio_actual"],
        segundosAcumulados: json["segundos_acumulados"],
    );

    Map<String, dynamic> toJson() => {
        "estado": estado,
        "inicio_actual": inicioActual,
        "segundos_acumulados": segundosAcumulados,
    };
}
