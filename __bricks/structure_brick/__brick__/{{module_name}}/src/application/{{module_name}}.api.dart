import '../../{{module_name}}.feature.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final {{module_name.camelCase()}}ApiProvider = Provider<{{module_name.pascalCase()}}Api>((ref) {
  final {{module_name.camelCase()}}Repository = ref.read({{module_name.camelCase()}}RepositoryProvider);
  return {{module_name.pascalCase()}}Api(
{{module_name.camelCase()}}Repository: {{module_name.camelCase()}}Repository,
  );
});


final class {{module_name.pascalCase()}}Api {
  {{module_name.pascalCase()}}Api({ required this.{{module_name.camelCase()}}Repository});


final I{{module_name.pascalCase()}}Repository {{module_name.camelCase()}}Repository;

}