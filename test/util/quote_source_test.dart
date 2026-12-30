import 'package:flutter_test/flutter_test.dart';
import 'package:pocket_scat/util/quote_category.dart';
import 'package:pocket_scat/util/quote_source.dart';

void main() {
  test('should search on name', () {
    const source = QuoteSource('Some Show', QuoteCategory.QUIZ, 'foo');
    expect(source.containsSearchTerm('some show'), true);
    expect(source.containsSearchTerm('sOmE sHoW'), true);
    expect(source.containsSearchTerm('SHOW'), true);
    expect(source.containsSearchTerm('foo'), false);
  });

  test('should search on search terms', () {
    const source = QuoteSource('Some Show', QuoteCategory.QUIZ, 'foo', 'other search terms');
    expect(source.containsSearchTerm('some show'), true);
    expect(source.containsSearchTerm('Other SEARCH'), true);
  });

  test('should be searchable by quote category', () {
    const source = QuoteSource('Some Show', QuoteCategory.QUIZ, '');
    expect(source.containsSearchTerm('quiz'), true);
    expect(source.containsSearchTerm('QuIz'), true);
    expect(source.containsSearchTerm('kids tv'), false);
  });
}
