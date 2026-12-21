import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/modules/profil_et_identification_de_lagriculteur/services/pin_service.dart';

void main() {
  final service = PinService(iterations: 100);

  test('le PIN haché est vérifié et jamais stocké en clair', () {
    final stored = service.hash('1234');
    expect(stored.contains('1234'), isFalse);
    expect(service.verify('1234', stored), isTrue);
    expect(service.verify('4321', stored), isFalse);
  });

  test('deux hachages du même PIN diffèrent (sel aléatoire)', () {
    expect(service.hash('0000'), isNot(service.hash('0000')));
  });

  test('valeurs stockées invalides refusées', () {
    expect(service.verify('1234', null), isFalse);
    expect(service.verify('1234', 'nimporte-quoi'), isFalse);
    expect(service.verify('1234', r'%%%$%%%'), isFalse);
  });

  test('format du PIN', () {
    expect(PinService.isValidFormat('1234'), isTrue);
    expect(PinService.isValidFormat('123'), isFalse);
    expect(PinService.isValidFormat('12a4'), isFalse);
    expect(PinService.isValidFormat('12345'), isFalse);
  });
}
