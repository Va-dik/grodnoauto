import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/my_points/data/dto/bonus_program_text_dto.dart';

void main() {
  test('parses nested bonus program HTML from the API response', () {
    const html = '<ul><li><h4>Программа бонусных баллов</h4></li></ul>';

    final response = BonusProgramTextResponseDto.fromJson({
      'success': true,
      'data': {'text': html},
    });

    expect(response.success, isTrue);
    expect(response.data?.text, html);
  });
}
