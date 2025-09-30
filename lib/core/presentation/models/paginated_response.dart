class PaginatedResponse<T> {
  final List<T> items;
  final int page;
  final int totalPages;
  final int totalRecords;

  PaginatedResponse({
    required this.items,
    required this.page,
    required this.totalPages,
    required this.totalRecords,
  });

  /// Generic factory that lets you specify the list key ("categories", "products", "orders", ...)
  factory PaginatedResponse.fromMap(
    Map<String, dynamic> map, {
    required String listKey,
    required T Function(Map<String, dynamic>) fromMap,
  }) {
    final list = (map[listKey] as List? ?? const []);
    final pagination = (map['pagination'] as Map<String, dynamic>? ?? const {});
    return PaginatedResponse<T>(
      items: list.map<T>((e) => fromMap(e as Map<String, dynamic>)).toList(),
      page: (pagination['page'] ?? 1) as int,
      totalPages: (pagination['totalPages'] ?? 1) as int,
      totalRecords: (pagination['totalRecords'] ?? 0) as int,
    );
  }
}
