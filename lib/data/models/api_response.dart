import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable()
class ApiResponse {
  final bool success;
  final String? message;
  final dynamic data;
  final List<dynamic>? dataList;
  final int? count;
  final ApiPagination? pagination;

  const ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.dataList,
    this.count,
    this.pagination,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) => _$ApiResponseFromJson(json);
  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);
}

@JsonSerializable()
class ApiPagination {
  final int page;
  final int pages;
  final int total;

  const ApiPagination({
    required this.page,
    required this.pages,
    required this.total,
  });

  factory ApiPagination.fromJson(Map<String, dynamic> json) => _$ApiPaginationFromJson(json);
  Map<String, dynamic> toJson() => _$ApiPaginationToJson(this);
}