import 'item.dart';

/// Aviso de pocas existencias: un correo, un mensaje, una alarma.
abstract interface class StockAlert {
  Future<void> lowStock(Item item);
}
