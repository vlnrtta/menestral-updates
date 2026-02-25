// ignore_for_file: must_be_immutable
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:menestral/constants/action_bottom_sheet.dart';
import 'package:menestral/constants/app_colors.dart';
import 'package:menestral/constants/app_fontsize.dart';
import 'package:menestral/constants/badge.dart';
import 'package:menestral/constants/loading_screen.dart';
import 'package:menestral/constants/solid_button.dart';
import 'package:menestral/constants/subtle_button.dart';
import 'package:menestral/controllers/controller.dart';
import 'package:menestral/models/ordenTrabajo.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:universal_html/html.dart' as html;
import 'package:printing/printing.dart';

class OrdenTrabajoDetalle extends StatefulWidget {
  OrdenTrabajo ordenTrabajo;
  OrdenTrabajoDetalle({super.key, required this.ordenTrabajo});

  @override
  State<OrdenTrabajoDetalle> createState() => _OrdenTrabajoDetalleState();
}

class _OrdenTrabajoDetalleState extends State<OrdenTrabajoDetalle> {
  late Controller con;
  var loading = true.obs;

  @override
  void initState() {
    super.initState();
    con = Get.put(Controller());
    loading.value = false;
  }

  String sumarTresSemanasString(String fechaString) {
    final fecha = DateTime.parse(fechaString);
    final nuevaFecha = fecha.add(const Duration(days: 21));

    final year = nuevaFecha.year.toString().padLeft(4, '0');
    final month = nuevaFecha.month.toString().padLeft(2, '0');
    final day = nuevaFecha.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  Future<void> _generarPresupuestoPDF() async {
    final pdf = pw.Document();

    final orden = widget.ordenTrabajo;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(0),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [

                /// HEADER EMPRESA
                pw.Text(
                  "EL MENESTRAL",
                  style: pw.TextStyle(
                    fontSize: 22,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text("Maderas · Melaminas · Hierro · Fabricación"),
                pw.SizedBox(height: 20),

                pw.Text("Av. San Martín 427"),
                pw.Text("Almafuerte Córdoba 5854"),
                pw.Text("Argentina"),

                pw.SizedBox(height: 40),

                /// TITULO
                pw.Text(
                  "Número de cotización ${orden.id}",
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                pw.SizedBox(height: 20),

                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Fecha de cotización",
                          ),
                          pw.Text(
                            orden.fechas.creacion,
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),

                          pw.SizedBox(height: 16),

                          pw.Text(
                            "Cliente",
                          ),
                          pw.Text(
                            orden.cliente.nombre,
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ]
                      ),
                    ),

                    pw.Expanded(
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Vencimiento",
                          ),
                          pw.Text(
                            sumarTresSemanasString(orden.fechas.creacion),
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),

                          pw.SizedBox(height: 16),

                          pw.Text(
                            "Vendedor",
                          ),
                          pw.Text(
                            "Maximiliano Claudio Palacios",
                            style: pw.TextStyle(
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                        ]
                      ),
                    ),

                  ],
                ),

                pw.SizedBox(height: 30),

                /// TABLA
                pw.Table(
                  border: pw.TableBorder(
                    horizontalInside: pw.BorderSide(width: 0.5),
                  ),
                  columnWidths: {
                    0: const pw.FlexColumnWidth(3),
                    1: const pw.FlexColumnWidth(1),
                    2: const pw.FlexColumnWidth(1),
                    3: const pw.FlexColumnWidth(1),
                  },
                  children: [

                    /// HEADER TABLA
                    pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text("Descripción", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text("Cantidad", style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text("Precio Unit."),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text("Importe"),
                        ),
                      ],
                    ),

                    /// FILAS MATERIALES
                    ...orden.materiales.map((m) {
                      return pw.TableRow(
                        children: [
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(8),
                            child: pw.Text(m.nombre),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(8),
                            child: pw.Text(m.cantidad),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(8),
                            child: pw.Text("-"),
                          ),
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(8),
                            child: pw.Text("-"),
                          ),
                        ],
                      );
                    }).toList(),

                    /// MANO DE OBRA
                    pw.TableRow(
                      children: [
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text("Mano de Obra"),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text("${orden.tiempos.horasEstimadas} hs"),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text("-"),
                        ),
                        pw.Padding(
                          padding: const pw.EdgeInsets.all(8),
                          child: pw.Text(con.normalizarMonto(orden.costos.manoObra)),
                        ),
                      ],
                    ),
                  ],
                ),

                pw.SizedBox(height: 30),

                /// TOTAL
                pw.Align(
                  alignment: pw.Alignment.centerRight,
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        "Total",
                        style: pw.TextStyle(fontSize: 16),
                      ),
                      pw.Text(
                        con.normalizarMonto(orden.costos.totalEstimado),
                        style: pw.TextStyle(
                          fontSize: 20,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                pw.Spacer(),

                pw.Divider(),

                pw.Text("+54 9 3571 418616"),
                pw.Text("elmenestralmaderas@gmail.com"),
              ],
            ),
          );
        },
      ),
    );

    await _descargarPDF(pdf);
  }

  Future<void> _descargarPDF(pw.Document pdf) async {
    final Uint8List bytes = await pdf.save();

    final fileName = "Presupuesto_OT${widget.ordenTrabajo.id}.pdf";

    if (kIsWeb) {
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.AnchorElement(href: url)
      ..setAttribute("download", fileName)
      ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final dir = await getApplicationDocumentsDirectory();
      final file = File("${dir.path}/$fileName");
      await file.writeAsBytes(bytes);

      // Abre automáticamente preview
      await Printing.layoutPdf(onLayout: (format) async => bytes);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 1100;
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
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  _buildAnimatedHeader(isWide),
                  _headerSeccion(),
                  _clienteSeccion(),
                  _trabajoSeccion(),
                  _fechasSeccion(),
                  _tiemposSeccion(),
                  _costosSeccion(),
                  _materialesSeccion(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ]
      ),
    );
  }

  Widget _buildAnimatedHeader(bool isWide) {
    return Container(
      alignment: Alignment.centerLeft,
      width: double.infinity,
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context, true),
              child: Icon(CupertinoIcons.arrow_left, color: AppColors.semantics.text.body, size: 28)
            ),
            
            GestureDetector(
              onTap: () {
                _opcionesGenerarPresupuesto();
              },
              child: Icon(CupertinoIcons.doc_text, color: AppColors.semantics.text.body, size: 28)
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerSeccion() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Orden #${widget.ordenTrabajo.id}",
                style: TextStyle(
                  fontSize: Fontsize.h2,
                  fontWeight: FontWeight.bold,
                  color: AppColors.semantics.text.body,
                ),
              ),

              AppBadge(
                text: widget.ordenTrabajo.estado == "iniciada" ? con.capitalizar(widget.ordenTrabajo.tiempos.cronometro.estado) : con.capitalizar(widget.ordenTrabajo.estado),
                type: widget.ordenTrabajo.estado == "pendiente"
                ? AppBadgeType.warning
                : widget.ordenTrabajo.estado == "terminada"
                  ? AppBadgeType.information
                  : widget.ordenTrabajo.estado == "entregado"
                    ? AppBadgeType.success
                    : widget.ordenTrabajo.estado == "iniciada"
                      ? AppBadgeType.action
                      : AppBadgeType.error,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            widget.ordenTrabajo.trabajo,
            style: TextStyle(
              fontSize: Fontsize.h3,
              fontWeight: FontWeight.w600,
              color: AppColors.semantics.text.body,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                CupertinoIcons.exclamationmark_triangle_fill,
                size: 16,
                color: widget.ordenTrabajo.prioridad.toLowerCase() == "alta"
                  ? AppColors.semantics.text.error
                  : widget.ordenTrabajo.prioridad.toLowerCase() == "media"
                    ? AppColors.semantics.text.warning
                    : AppColors.semantics.text.secondary,
              ),
              const SizedBox(width: 6),
              Text(
                "Prioridad: ${con.capitalizar(widget.ordenTrabajo.prioridad)}",
                style: TextStyle(
                  fontSize: Fontsize.body,
                  color: widget.ordenTrabajo.prioridad.toLowerCase() == "alta"
                    ? AppColors.semantics.text.error
                    : widget.ordenTrabajo.prioridad.toLowerCase() == "media"
                      ? AppColors.semantics.text.warning
                      : AppColors.semantics.text.secondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _clienteSeccion() {
    return _seccionBase(
      titulo: "Cliente",
      icono: CupertinoIcons.person,
      hijos: [
        _filaDatos("Nombre", widget.ordenTrabajo.cliente.nombre),
        const SizedBox(height: 12),
        _filaDatos("Teléfono", widget.ordenTrabajo.cliente.telefono),
        const SizedBox(height: 12),
        _filaDatos("Dirección", widget.ordenTrabajo.cliente.direccion),
      ],
    );
  }

  Widget _trabajoSeccion() {
    return _seccionBase(
      titulo: "Descripción del Trabajo",
      icono: CupertinoIcons.doc_text,
      hijos: [
        Text(
          widget.ordenTrabajo.descripcion,
          style: TextStyle(
            fontSize: Fontsize.body,
            color: AppColors.semantics.text.secondary,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _fechasSeccion() {
    return _seccionBase(
      titulo: "Fechas",
      icono: CupertinoIcons.calendar,
      hijos: [
        _filaDatos(
          "Creación",
          con.formatearFechayDia(widget.ordenTrabajo.fechas.creacion),
        ),
        const SizedBox(height: 12),
        _filaDatos(
          "Inicio Estimado",
          con.formatearFechayDia(widget.ordenTrabajo.fechas.inicioEstimada),
        ),
        const SizedBox(height: 12),
        _filaDatos(
          "Entrega Estimada",
          con.formatearFechayDia(widget.ordenTrabajo.fechas.entregaEstimada),
        ),
      ],
    );
  }

  Widget _tiemposSeccion() {
    return _seccionBase(
      titulo: "Tiempos",
      icono: CupertinoIcons.timer,
      hijos: [
        _filaDatos(
          "Horas Estimadas",
          "${widget.ordenTrabajo.tiempos.horasEstimadas}h",
        ),
        const SizedBox(height: 12),
        _filaDatos(
          "Horas Trabajadas",
          "${widget.ordenTrabajo.tiempos.horasTrabajadas}h",
        ),
        const SizedBox(height: 12),
        _filaDatos(
          "Diferencia",
          "${(widget.ordenTrabajo.tiempos.horasEstimadas - widget.ordenTrabajo.tiempos.horasTrabajadas).toString()}h",
          colorDiferencia: (widget.ordenTrabajo.tiempos.horasEstimadas - widget.ordenTrabajo.tiempos.horasTrabajadas) < 0,
        ),
        const SizedBox(height: 12),
        _filaDatos(
          "Estado Cronómetro",
          con.capitalizar(widget.ordenTrabajo.tiempos.cronometro.estado),
        ),
      ],
    );
  }

  Widget _costosSeccion() {
    final costos = widget.ordenTrabajo.costos;
    return _seccionBase(
      titulo: "Costos",
      icono: CupertinoIcons.money_dollar,
      hijos: [
        _filaDatos(
          "Materiales",
          con.normalizarMonto(costos.materiales),
        ),
        const SizedBox(height: 12),
        _filaDatos(
          "Mano de Obra",
          con.normalizarMonto(costos.manoObra),
        ),
        const SizedBox(height: 12),
        _filaDatos(
          "Otros",
          con.normalizarMonto(costos.otros),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.semantics.surface.success,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total Estimado",
                style: TextStyle(
                  fontSize: Fontsize.body,
                  fontWeight: FontWeight.w600,
                  color: AppColors.semantics.text.success,
                ),
              ),
              Text(
                con.normalizarMonto(costos.totalEstimado),
                style: TextStyle(
                  fontSize: Fontsize.h3,
                  fontWeight: FontWeight.bold,
                  color: AppColors.semantics.text.success,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _materialesSeccion() {
    final materiales = widget.ordenTrabajo.materiales;
    
    return _seccionBase(
      titulo: "Materiales",
      icono: CupertinoIcons.cube_box,
      hijos: [
        if (materiales.isEmpty)
          Text(
            "No hay materiales registrados",
            style: TextStyle(
              fontSize: Fontsize.body,
              color: AppColors.semantics.text.secondary,
              fontStyle: FontStyle.italic,
            ),
          )
        else
          Column(
            children: [
              for (int i = 0; i < materiales.length; i++) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.gray.c50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              materiales[i].nombre,
                              style: TextStyle(
                                fontSize: Fontsize.body,
                                fontWeight: FontWeight.w600,
                                color: AppColors.semantics.text.body,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Cantidad: ${materiales[i].cantidad}",
                              style: TextStyle(
                                fontSize: Fontsize.bodySmall,
                                color: AppColors.semantics.text.secondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        CupertinoIcons.check_mark_circled,
                        size: 20,
                        color: AppColors.semantics.text.success,
                      ),
                    ],
                  ),
                ),
                if (i < materiales.length - 1)
                  const SizedBox(height: 8),
              ]
            ],
          ),
      ],
    );
  }

  Widget _seccionBase({
    required String titulo,
    required IconData icono,
    required List<Widget> hijos,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icono,
                size: 20,
                color: AppColors.semantics.text.detail,
              ),
              const SizedBox(width: 8),
              Text(
                titulo,
                style: TextStyle(
                  fontSize: Fontsize.h3,
                  fontWeight: FontWeight.w600,
                  color: AppColors.semantics.text.body,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...hijos,
        ],
      ),
    );
  }

  Widget _filaDatos(
    String etiqueta,
    String valor, {
    bool colorDiferencia = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          etiqueta,
          style: TextStyle(
            fontSize: Fontsize.body,
            color: AppColors.semantics.text.secondary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            valor,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: Fontsize.body,
              fontWeight: FontWeight.w600,
              color: colorDiferencia
                ? AppColors.semantics.text.error
                : AppColors.semantics.text.body,
            ),
          ),
        ),
      ],
    );
  }

  void _opcionesGenerarPresupuesto() {
    ActionBottomSheet.show(
      context,
      title: Text(
        "Generar Presupuesto",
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
            Text(
              "¿Desea generar un presupuesto PDF para esta orden de trabajo?",
              style: TextStyle(
                color: AppColors.semantics.text.body,
                fontSize: Fontsize.body,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: SubtleButton(
                    text: "Cancelar",
                    type: SubtleButtonType.brand,
                    onPressed: () async {
                      Get.back();
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SolidButton(
                    text: "Generar",
                    onPressed: () {
                      Get.back();
                      _generarPresupuestoPDF();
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