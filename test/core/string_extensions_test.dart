import 'package:flutter_test/flutter_test.dart';
import 'package:tallee/core/extensions/extensions.dart';

void main() {
  group('compareIgnoringCaseTo', () {
    List<String> sorted(List<String> names) =>
        List.of(names)..sort(compareIgnoringCase);

    test('should ignore upper-/lowercase', () {
      expect(sorted(['bert', 'Anna', 'carl']), ['Anna', 'bert', 'carl']);
    });

    test('should sort umlauts like their base letters', () {
      expect(sorted(['Zoe', 'Ölaf', 'Otto', 'Ärger', 'Bert', 'Ute', 'Übel']), [
        'Ärger',
        'Bert',
        'Ölaf',
        'Otto',
        'Übel',
        'Ute',
        'Zoe',
      ]);
    });

    test('should sort ß like ss and other diacritics like base letters', () {
      expect(sorted(['Strasse', 'Straße', 'Stern']), [
        'Stern',
        'Strasse',
        'Straße',
      ]);
      expect(sorted(['Zoe', 'Émile', 'Felix']), ['Émile', 'Felix', 'Zoe']);
    });

    test('should only return 0 for strings equal ignoring case', () {
      expect('anna'.compareIgnoringCaseTo('ANNA'), 0);
      expect('Arger'.compareIgnoringCaseTo('Ärger'), isNegative);
      expect('Ärger'.compareIgnoringCaseTo('Arger'), isPositive);
    });

    test('should be used by sortByLowercaseName', () {
      final names = ['Ölaf', 'Zoe', 'Anna']..sortByLowercaseName((n) => n);
      expect(names, ['Anna', 'Ölaf', 'Zoe']);
    });
  });
}
