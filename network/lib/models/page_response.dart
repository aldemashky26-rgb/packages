import 'pagination_model.dart';

class PageResponse<T> {
  final PaginationData pagination;
  final List<T> data;

  PageResponse({
    required this.pagination,
    required this.data,
  });
}

