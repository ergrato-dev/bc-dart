import '../domain/entities/item.dart';

/// Lo que puede mostrar una pantalla de elementos: exactamente uno de estos casos.
sealed class ItemsState {
  const ItemsState();
}

class ItemsInitial extends ItemsState {
  const ItemsInitial();
}

class ItemsLoading extends ItemsState {
  const ItemsLoading();
}

class ItemsLoaded extends ItemsState {
  const ItemsLoaded(this.items);

  final List<Item> items;
}

class ItemsError extends ItemsState {
  const ItemsError(this.message);

  final String message;
}
