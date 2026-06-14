import 'dart:async';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:network/network.dart';

import 'exceptions/app_exceptions.dart';
import 'models/page_response.dart';
import 'models/pagination_model.dart';

/// A base class for repository handling data fetching, parsing and pagination.
class BaseRepository {
  /// Performs data fetching and parsing based on provided functions.
  ///
  /// The [datasource] function is responsible for fetching the raw data.
  ///
  /// The [modelParser] function, if provided, is responsible for parsing the raw data into the desired model.
  ///
  /// Returns the parsed model or null, depending on whether parsing was requested.
  ///
  /// Throws a [NetworkException] if any errors occur during parsing.
  Future<T> repository<T>(
    Future<dynamic> Function() datasource, {
    dynamic modelParser,
    bool paginate = false,
    String? dataKey,
  }) async {
    try {
      // Call the api that fetches result json.
      final result = await datasource.call();

      // Extract the JSON data based on the provided dataKey, if any.
      final json = dataKey != null ? result[dataKey] : result;

      //If no modelParser is provided return raw json
      if (modelParser == null) {
        return json as T;
      }

      // Handle pagination if the paginate flag is true.
      if (paginate) {
        // When paginate is true, modelParser parses individual items
        final itemParser =
            modelParser as dynamic Function(Map<String, dynamic>);
        return _getPaginatedData(
              result as Map<String, dynamic>,
              json as List<dynamic>,
              itemParser,
            )
            as T;
      }

      // Parse the JSON data using the modelParser function.
      final parser = modelParser as T Function(Map<String, dynamic>);
      return parser(json as Map<String, dynamic>);
    } on NetworkException {
      rethrow;
    } catch (e, stacktrace) {
      // In Debug, print where the parsing error happened
      debugPrint(e.toString());
      debugPrint(stacktrace.toString());
      throw ParsingException();
    }
  }

  /// Fetches and parses a list of items from the datasource.
  ///
  /// Use this method when you need to return a typed list (e.g., List<CategoryModel>).
  /// The [modelParser] must be a typed function that returns [T].
  ///
  /// Throws a [NetworkException] if any errors occur during parsing.
  Future<List<T>> repositoryList<T>(
    Future<dynamic> Function() datasource,
    T Function(Map<String, dynamic>) modelParser, {
    String? dataKey,
  }) async {
    try {
      final result = await datasource.call();
      print('result: $result');
      final json = dataKey != null ? result[dataKey] : result;
      print('json: $json');

      // Using .map() with a typed function creates a properly typed List<T>
      return (json as List<dynamic>)
          .map((e) => modelParser(e as Map<String, dynamic>))
          .toList();
    } on NetworkException {
      rethrow;
    } catch (e, stacktrace) {
      debugPrint(e.toString());
      debugPrint(stacktrace.toString());
      throw ParsingException();
    }
  }

  /// Handles paginated data fetching and parsing.
  /// Returns a [PageResponse] object containing pagination data and parsed items.
  PageResponse<T> _getPaginatedData<T>(
    Map<String, dynamic> result,
    List<dynamic> json,
    T Function(Map<String, dynamic>) modelParser,
  ) {
    final PaginationData paginationData = PaginationData.fromJson(
      result['pagination'] as Map<String, dynamic>,
    );

    // Using .map() with a typed function creates a properly typed List<T>
    final List<T> data = json
        .map((e) => modelParser(e as Map<String, dynamic>))
        .toList();

    return PageResponse(pagination: paginationData, data: data);
  }
}
