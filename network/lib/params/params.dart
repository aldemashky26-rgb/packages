import 'dart:async';
import 'package:dio/dio.dart';

/// The Main interface for the params

abstract class IMap {
  const IMap();

  Map<String, dynamic> toMap();
}

abstract class Params implements IMap {}

class ParamsWrapper extends Params {
  final Map<String, dynamic> params;

  ParamsWrapper(this.params);

  @override
  Map<String, dynamic> toMap() => params;
}

class IdParams extends Params {
  final String id;

  IdParams(this.id);

  @override
  Map<String, dynamic> toMap() => {'id': id};
}

class EmptyParams extends Params {
  @override
  Map<String, dynamic> toMap() => {};
}

abstract class FormDataParams extends Params {
  FutureOr<FormData> toFromData();

  FutureOr<FormData> toAsyncFormData();
}

class NoParams extends Params {
  @override
  Map<String, dynamic> toMap() => {};
}

class PagingParams extends Params {
  final int page;
  final int pageSize;

  PagingParams({this.page = 1, this.pageSize = 20});

  @override
  Map<String, dynamic> toMap() => {'pageNumber': page, 'pageSize': pageSize};
}

extension ParamsEx on Params {
  // We don't need to use this in the current structure
  FormData toFormData() {
    return FormData.fromMap(toMap());
  }

  dynamic get id => toMap()['id'];

  T? get<T>(String key) => toMap()[key] as T;
}
