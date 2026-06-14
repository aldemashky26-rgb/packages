class PaginationData {
  final int currentPage;
  final int perPage;
  final int total;
  final int pageCount;

  PaginationData({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.pageCount,
  });

  factory PaginationData.fromJson(Map<String, dynamic> json) => PaginationData(
        currentPage: json['current_page'] as int,
        perPage: json['per_page'] as int,
        total: json['total'] as int,
        pageCount: ((json['total'] as num) / (json['per_page'] as num)).ceil(),
      );

  Map<String, dynamic> toJson() => {
        'current_page': currentPage,
        'per_page': perPage,
        'total': total,
      };
}
