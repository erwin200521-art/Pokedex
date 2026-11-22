import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

/// Captura el widget identificado por [boundaryKey] (envuelto en un
/// `RepaintBoundary`) y lo guarda como PNG temporal listo para compartir
/// (RF-COM-01).
Future<File> captureWidgetToPng(
  GlobalKey boundaryKey, {
  required String fileName,
  double pixelRatio = 3,
}) async {
  final boundary =
      boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
  if (boundary == null) {
    throw StateError('El widget a capturar aún no está en pantalla');
  }
  final image = await boundary.toImage(pixelRatio: pixelRatio);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  if (bytes == null) throw StateError('No se pudo codificar la imagen');
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/$fileName');
  await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
  return file;
}
