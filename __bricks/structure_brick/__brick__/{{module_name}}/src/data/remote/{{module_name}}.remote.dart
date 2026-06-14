import 'package:blckout/core/network/datasource.dart';
import 'package:blckout/core/network/providers/network_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/network/models/network_request.dart';
import '../../../../../core/network/params/params.dart';

final {{module_name.camelCase()}}RemoteProvider = Provider.autoDispose<{{module_name.pascalCase()}}Remote>((ref) {
  return {{module_name.pascalCase()}}Remote(ref.read(networkClientProvider));
});

abstract class _{{module_name.pascalCase()}}Routes {
  _{{module_name.pascalCase()}}Routes._();

  static const String example = '/example';
}

final class {{module_name.pascalCase()}}Remote extends BaseDataSource {
  {{module_name.pascalCase()}}Remote(super._networkClient);

  Future<Map<String, dynamic>> example(Params params) async {
    return await makeRequest(
      endpoint: _{{module_name.pascalCase()}}Routes.example,
      method: NetworkMethod.get,
      queryParams: params.toMap(),
    );
  }
}