import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car_update_input.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/service_history_entry.dart';

abstract interface class GarageRepository {
  Future<Result<List<GarageCar>>> getGarage();

  Future<Result<GarageCar>> getCar({required int id});

  Future<Result<List<ServiceHistoryEntry>>> getServiceHistory({
    required String vin,
  });

  Future<Result<bool>> downloadServiceHistoryReport({
    required String file,
    required void Function(int received, int total) onProgress,
  });

  Future<Result<bool>> addCar({required String vin});

  Future<Result<bool>> updateCar({required GarageCarUpdateInput input});

  Future<Result<bool>> deleteCar({required int id});
}
