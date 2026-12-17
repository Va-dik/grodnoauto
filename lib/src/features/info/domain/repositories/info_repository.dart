import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';

abstract interface class InfoRepository {
  Future<Result<List<InfoItem>>> getInfo();

  Future<Result<InfoItem>> getInfoItem({required String slug});
}
