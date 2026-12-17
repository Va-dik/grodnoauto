import 'package:grodno_sto/src/core/data/models/result_model/result.dart';

abstract interface class BonusProgramRepository {
  Future<Result<String>> getBonusProgramText();
}
