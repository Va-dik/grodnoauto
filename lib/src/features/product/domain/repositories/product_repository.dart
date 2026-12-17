import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';

abstract interface class ProductRepository {
  Future<Result<ProductDetails>> getProductBySlug(String slug);

  Future<Result<double>> getUsdExchangeRate();
}
