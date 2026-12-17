import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_details.freezed.dart';

@freezed
sealed class ProductDetails with _$ProductDetails {
  const factory ProductDetails({
    required int id,
    required String name,
    required String slug,
    String? promoUrl,
    String? description,
    String? sostav,
    String? additionalInfo,
    String? brandName,
    String? categoryName,
    @Default([]) List<String> images,
    double? price,
    double? originalPrice,
    @Default(false) bool isAvailable,
    @Default(false) bool isPriceReduced,
    // test_drive_available с сайта: выключен — баннера тест-драйва нет.
    @Default(false) bool testDriveAvailable,
    @Default([]) List<ProductDetailsMetka> metkas,
    @Default([]) List<ProductSpecification> specifications,
  }) = _ProductDetails;
}

@freezed
sealed class ProductDetailsMetka with _$ProductDetailsMetka {
  const factory ProductDetailsMetka({
    int? id,
    required String name,
    String? colorBackground,
    String? colorText,
    String? image,
    int? order,
    bool? activeMain,
  }) = _ProductDetailsMetka;
}

@freezed
sealed class ProductSpecification with _$ProductSpecification {
  const factory ProductSpecification({
    required String name,
    required String value,
    @Default(ProductSpecificationGroup.technical)
    ProductSpecificationGroup group,
  }) = _ProductSpecification;
}

enum ProductSpecificationGroup { technical, modification, engine }
