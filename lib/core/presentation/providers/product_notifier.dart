// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:meenakshitrading/core/domain/repositories/product_repository.dart';
// import '../../../shared/domain/models/pagination_state.dart';
// import '../models/product_data.dart';

// class ProductNotifier
//     extends StateNotifier<PaginationState<List<ProductData>>> {
//   final ProductRepository repository;

//   int _currentPage = 1;
//   int _totalPages = 1;

//   ProductNotifier(this.repository) : super(const PaginationState.loading()) {
//     fetchProducts();
//   }

//   Future<void> fetchProducts({bool isLoadMore = false}) async {
//     if (isLoadMore) {
//       final existing = state.maybeWhen(
//         data: (d) => d,
//         onLoadingMore: (d) => d,
//         orElse: () => <ProductData>[],
//       );
//       state = PaginationState.onLoadingMore(existing);
//       _currentPage++;
//     } else {
//       _currentPage = 1;
//       state = const PaginationState.loading();
//     }

//     try {
//       final queryParams = {"page": _currentPage, "limit": 10};
//       final response = await repository.getAllProducts(
//         queryParams: queryParams,
//       );

//       _totalPages = response.totalPages;

//       if (isLoadMore) {
//         final existing = state.maybeWhen(
//           data: (d) => d,
//           onLoadingMore: (d) => d,
//           orElse: () => <ProductData>[],
//         );
//         state = PaginationState.data([...existing, ...response.items]);
//       } else {
//         state = PaginationState.data(response.items);
//       }
//     } catch (e, st) {
//       state = PaginationState.error(e, st);
//     }
//   }

//   bool get hasMore => _currentPage < _totalPages;
// }
