import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/product/data/datasources/remote/usd_exchange_rate_remote_data_source.dart';

void main() {
  test('reads the USD rate and normalizes it by the currency scale', () {
    final rate = parseUsdExchangeRate([
      {'Cur_Abbreviation': 'EUR', 'Cur_Scale': 1, 'Cur_OfficialRate': 3.5},
      {'Cur_Abbreviation': 'USD', 'Cur_Scale': 1, 'Cur_OfficialRate': 3.0091},
    ]);

    expect(rate, 3.0091);
  });

  test('rejects responses without a usable USD rate', () {
    expect(
      () => parseUsdExchangeRate([
        {'Cur_Abbreviation': 'USD', 'Cur_Scale': 0, 'Cur_OfficialRate': 3.0},
      ]),
      throwsFormatException,
    );
  });
}
