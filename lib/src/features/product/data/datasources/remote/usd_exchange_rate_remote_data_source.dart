import 'package:dio/dio.dart';

double parseExchangeRate(Object? response, String currencyCode) {
  if (response is! List<dynamic>) {
    throw const FormatException('Unexpected NBRB exchange rates response.');
  }

  final currencyRate = response
      .whereType<Map<String, dynamic>>()
      .where((rate) => rate['Cur_Abbreviation'] == currencyCode)
      .firstOrNull;
  if (currencyRate == null) {
    throw FormatException('$currencyCode rate is missing from NBRB response.');
  }

  final officialRate = currencyRate['Cur_OfficialRate'];
  final scale = currencyRate['Cur_Scale'];
  if (officialRate is! num || scale is! num || scale <= 0) {
    throw FormatException('Invalid $currencyCode rate in NBRB response.');
  }

  final ratePerUnit = officialRate / scale;
  if (!ratePerUnit.isFinite || ratePerUnit <= 0) {
    throw FormatException('Invalid $currencyCode rate in NBRB response.');
  }
  return ratePerUnit;
}

double parseUsdExchangeRate(Object? response) =>
    parseExchangeRate(response, 'USD');

double parseEurExchangeRate(Object? response) =>
    parseExchangeRate(response, 'EUR');

abstract interface class UsdExchangeRateRemoteDataSource {
  Future<double> getUsdExchangeRate();
}

final class UsdExchangeRateRemoteDataSourceImpl
    implements UsdExchangeRateRemoteDataSource {
  UsdExchangeRateRemoteDataSourceImpl({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://api.nbrb.by/exrates/',
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ),
          );

  final Dio _dio;

  @override
  Future<double> getUsdExchangeRate() async {
    final response = await _dio.get<dynamic>(
      'rates',
      queryParameters: const {'periodicity': 0},
    );
    return parseUsdExchangeRate(response.data);
  }

  Future<double> getEurExchangeRate() async {
    final response = await _dio.get<dynamic>(
      'rates',
      queryParameters: const {'periodicity': 0},
    );
    return parseEurExchangeRate(response.data);
  }
}
