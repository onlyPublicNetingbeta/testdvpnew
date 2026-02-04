import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:testdvp/domain/entities/user_entity.dart';
import 'package:testdvp/domain/repositories/user_repository.dart';

class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late MockUserRepository repository;

  setUp(() {
    repository = MockUserRepository();
  });

  test('getUsers retorna lista de usuarios', () {
    when(() => repository.getUsers()).thenReturn([]);

    final result = repository.getUsers();

    expect(result, isA<List<UserEntity>>());
    verify(() => repository.getUsers()).called(1);
  });
}
