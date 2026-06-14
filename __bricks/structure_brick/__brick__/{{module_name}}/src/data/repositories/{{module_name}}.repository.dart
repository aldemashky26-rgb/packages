
import 'package:blckout/core/network/params/params.dart';
import 'package:blckout/core/network/repository.dart';

import '../../../{{module_name}}.feature.dart';



import 'package:flutter_riverpod/flutter_riverpod.dart';

final {{module_name.camelCase()}}RepositoryProvider =
Provider.autoDispose<I{{module_name.pascalCase()}}Repository>((ref) {
  final {{module_name.camelCase()}}Locale = ref.read({{module_name.camelCase()}}LocaleProvider);
  final {{module_name.camelCase()}}Remote = ref.read({{module_name.camelCase()}}RemoteProvider);

  return {{module_name.pascalCase()}}Repository (
{{module_name.camelCase()}}Locale: {{module_name.camelCase()}}Locale,
{{module_name.camelCase()}}Remote: {{module_name.camelCase()}}Remote,
  );
});

final class {{module_name.pascalCase()}}Repository extends BaseRepository implements I{{module_name.pascalCase()}}Repository{
{{module_name.pascalCase()}}Repository({ required this.{{module_name.camelCase()}}Remote, required this.{{module_name.camelCase()}}Locale}) : super();



  final {{module_name.pascalCase()}}Remote {{module_name.camelCase()}}Remote;
  final {{module_name.pascalCase()}}Locale {{module_name.camelCase()}}Locale;

  @override
  Future<void> example(Params params) async {
    return await repository<void>(
          () async {},
    );
  }
}

