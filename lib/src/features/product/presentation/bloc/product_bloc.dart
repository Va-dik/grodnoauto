import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';
import 'package:grodno_sto/src/features/product/domain/repositories/product_repository.dart';

part 'product_bloc.freezed.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository productRepository;

  ProductBloc({required this.productRepository})
    : super(const ProductState.initial()) {
    on<ProductEvent>((event, emit) async {
      await event.when(
        load: (slug) => _loadProduct(slug, emit),
        retry: (slug) => _loadProduct(slug, emit),
      );
    });
  }

  Future<void> _loadProduct(String slug, Emitter<ProductState> emit) async {
    emit(const ProductState.loading());
    final result = await productRepository.getProductBySlug(slug);
    await result.when<Future<void>>(
      success: (product) async {
        emit(ProductState.loaded(product));
        final rateResult = await productRepository.getUsdExchangeRate();
        rateResult.when(
          success: (rate) =>
              emit(ProductState.loaded(product, usdExchangeRate: rate)),
          failure: (_) {},
        );
      },
      failure: (message) async {
        emit(ProductState.failure(message, slug));
      },
    );
  }
}
