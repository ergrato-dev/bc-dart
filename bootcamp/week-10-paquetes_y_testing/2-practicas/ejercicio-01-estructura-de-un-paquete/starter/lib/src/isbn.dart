/// Detalle interno: no se exporta en `catalogo.dart`.
String normalizeIsbn(String raw) => raw.replaceAll(RegExp('[^0-9Xx]'), '').toUpperCase();
