import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/catalog_response_dto.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/product_dto.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_brand.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_page_result.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_product.dart';
import 'package:grodno_sto/src/features/catalog/domain/repositories/catalog_repository.dart';

final class CatalogRepositoryImpl implements CatalogRepository {
  CatalogRepositoryImpl({required this._remoteDataSource});

  final CatalogRemoteDataSource _remoteDataSource;

  @override
  Future<Result<List<CatalogBrand>>> getBrandHighlights() async {
    try {
      final response = await _remoteDataSource.getCatalog(page: 1, perPage: 1);
      if (response.success != true || response.data == null) {
        return const Result.failure(
          message: 'Не удалось загрузить марки автомобилей.',
        );
      }

      final names = {'jac', 'bestune', 'byd'};
      final brands = response.data!.filters?.brands
          .where(
            (brand) =>
                brand.id != null &&
                brand.name != null &&
                names.contains(brand.name!.trim().toLowerCase()),
          )
          .toList();
      if (brands == null) {
        return const Result.failure(
          message: 'В ответе каталога отсутствуют марки автомобилей.',
        );
      }

      final brandResponses = await Future.wait(
        brands.map(
          (brand) => _remoteDataSource.getCatalog(
            page: 1,
            perPage: 1,
            brandId: brand.id,
          ),
        ),
      );
      final highlights = <CatalogBrand>[];
      for (var index = 0; index < brands.length; index++) {
        final brand = brands[index];
        final brandResponse = brandResponses[index];
        final brandData = brandResponse.data;
        if (brandResponse.success != true || brandData == null) {
          return const Result.failure(
            message: 'Не удалось загрузить марки автомобилей.',
          );
        }

        final modelCount = brandData.pagination?.total;
        if (modelCount == null) {
          return const Result.failure(
            message: 'Не удалось определить количество моделей марки.',
          );
        }

        final product = brandData.products.isEmpty
            ? null
            : brandData.products.first;
        final productImageCandidates = [
          ...?product?.gallery,
          product?.image,
          product?.mainImage,
        ];
        final productImages = productImageCandidates
            .whereType<String>()
            .map((image) => image.trim())
            .where((image) => image.isNotEmpty)
            .toList();
        final productImage = productImages.isEmpty ? null : productImages.first;
        highlights.add(
          CatalogBrand(
            id: brand.id!,
            name: brand.name!,
            modelsAmount: modelCount,
            imageUrl: productImage ?? brand.image,
          ),
        );
      }

      highlights.sort((left, right) {
        const order = {'jac': 0, 'bestune': 1, 'byd': 2};
        return order[left.name.trim().toLowerCase()]!.compareTo(
          order[right.name.trim().toLowerCase()]!,
        );
      });
      return Result.success(data: highlights);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load catalog brand highlights',
        error: error.response?.data,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось загрузить марки автомобилей.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse catalog brand highlights',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать марки автомобилей.',
      );
    }
  }

  @override
  Future<Result<CatalogPageResult>> getCatalog({
    required int page,
    required int perPage,
    int? brandId,
    String? categorySlug,
    CatalogFilterSelection? filters,
    String? search,
  }) async {
    try {
      var requestedPage = page;
      final normalizedSearch = search?.trim().toLowerCase();
      final matchingSearchProducts = <CatalogProduct>[];
      while (true) {
        // /catalog/search only returns in-stock products from Belarus; scan the
        // regular catalog to search the same products the catalog displays.
        final response = await _remoteDataSource.getCatalog(
          page: requestedPage,
          perPage: perPage,
          brandId: brandId,
          filters: filters,
        );
        if (response.success != true || response.data == null) {
          return const Result.failure(message: 'Не удалось загрузить каталог.');
        }

        final data = response.data!;
        final pagination = data.pagination;
        final currentPage = pagination?.currentPage ?? requestedPage;
        final lastPage = pagination?.lastPage ?? requestedPage;
        final products = data.products
            .where(
              (product) =>
                  categorySlug == null ||
                  product.category?.slug == categorySlug,
            )
            .where(
              (product) =>
                  normalizedSearch == null ||
                  normalizedSearch.isEmpty ||
                  product.name.toLowerCase().contains(normalizedSearch),
            )
            .map((product) => product.toEntity())
            .toList();
        final filterOptions = _mapFilterOptions(data.filters);
        if (normalizedSearch != null && normalizedSearch.isNotEmpty) {
          matchingSearchProducts.addAll(products);
          if (matchingSearchProducts.length >= perPage ||
              currentPage >= lastPage) {
            return Result.success(
              data: CatalogPageResult(
                products: matchingSearchProducts.take(perPage).toList(),
                currentPage: currentPage,
                lastPage: lastPage,
                filterOptions: filterOptions,
              ),
            );
          }
          requestedPage = currentPage + 1;
          continue;
        }

        if (products.isNotEmpty ||
            categorySlug == null ||
            currentPage >= lastPage) {
          return Result.success(
            data: CatalogPageResult(
              products: products,
              currentPage: currentPage,
              lastPage: lastPage,
              filterOptions: filterOptions,
            ),
          );
        }
        requestedPage = currentPage + 1;
      }
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load catalog',
        error: error.response?.data,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить каталог.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse catalog response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось обработать каталог.');
    }
  }

  CatalogFilterOptions? _mapFilterOptions(CatalogFiltersDto? filters) {
    if (filters == null) return null;

    List<CatalogFilterOption> mapOptions(
      List<CatalogFilterOptionDto> options,
    ) => options
        .where(
          (option) =>
              option.id != null &&
              option.name != null &&
              option.name!.trim().isNotEmpty,
        )
        .map(
          (option) =>
              CatalogFilterOption(id: option.id!, name: option.name!.trim()),
        )
        .toList(growable: false);

    final attributes = filters.filterAttributeVariant
        .where(
          (attribute) =>
              attribute.filter == true &&
              attribute.name != null &&
              attribute.name!.trim().isNotEmpty &&
              attribute.slug != null &&
              attribute.slug!.trim().isNotEmpty,
        )
        .map(
          (attribute) => CatalogAttributeFilter(
            name: attribute.name!.trim(),
            slug: attribute.slug!.trim(),
            variants: mapOptions(
              attribute.variants
                  .map(
                    (variant) => CatalogFilterOptionDto(
                      id: variant.id,
                      name: variant.name,
                    ),
                  )
                  .toList(),
            ),
          ),
        )
        .where((attribute) => attribute.variants.isNotEmpty)
        .toList(growable: false);

    return CatalogFilterOptions(
      brands: mapOptions(filters.brands),
      shops: mapOptions(filters.shops),
      metkas: mapOptions(filters.metkas),
      attributes: attributes,
    );
  }
}
