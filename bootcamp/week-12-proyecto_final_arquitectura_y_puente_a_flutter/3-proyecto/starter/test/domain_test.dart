// Tests dados: ejecútalos con `dart test`. No los modifiques; escribe los tuyos en `test/own/`.
import 'package:capstone_dominio/domain/entities/item.dart';
import 'package:capstone_dominio/domain/failures.dart';
import 'package:capstone_dominio/domain/repositories/items_repository.dart';
import 'package:capstone_dominio/domain/usecases/create_item.dart';
import 'package:capstone_dominio/domain/usecases/get_items.dart';
import 'package:test/test.dart';

class FakeRepository implements ItemsRepository {
  FakeRepository([this.items = const []]);

  List<Item> items;

  @override
  Future<List<Item>> getItems() async => items;

  @override
  Future<void> createItem(Item item) async => items = [...items, item];
}

void main() {
  const alfa = Item(id: 'X1', name: 'Alfa', quantity: 3);
  const beta = Item(id: 'X2', name: 'beta', quantity: 1);
  const gama = Item(id: 'X3', name: 'Gama', quantity: 0);

  test('Paso 1: ordena por nombre sin modificar la lista original', () async {
    final repository = FakeRepository(const [gama, beta, alfa]);
    expect(await GetItems(repository)(), [alfa, beta, gama]);
    expect(repository.items, [gama, beta, alfa]);
  });

  test('Paso 2: guarda un elemento válido', () async {
    final repository = FakeRepository();
    await CreateItem(repository)(alfa);
    expect(repository.items, [alfa]);
  });

  test('Paso 2: reúne todos los errores y no guarda', () async {
    final repository = FakeRepository();
    await expectLater(
      CreateItem(repository)(const Item(id: ' ', name: '', quantity: -1)),
      throwsA(
        isA<ValidationFailure>().having((f) => f.errors.length, 'errores', greaterThanOrEqualTo(3)),
      ),
    );
    expect(repository.items, isEmpty);
  });

  test('Paso 2: rechaza un id repetido', () async {
    final repository = FakeRepository([alfa]);
    await expectLater(CreateItem(repository)(alfa), throwsA(isA<DuplicateFailure>()));
    expect(repository.items, hasLength(1));
  });
}
