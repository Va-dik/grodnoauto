import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';

abstract interface class ServicesRepository {
  Future<Result<List<ServiceCenterModel>>> getServices();
}
