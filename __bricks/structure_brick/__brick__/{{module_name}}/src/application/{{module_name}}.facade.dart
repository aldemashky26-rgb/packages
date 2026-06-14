import 'package:blckout/core/network/params/params.dart';
import 'package:blckout/core/network/result/result.index.dart';
import 'package:blckout/core/network/repository.dart';
import '../../{{module_name}}.feature.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final {{module_name.camelCase()}}FacadeProvider = Provider<{{module_name.pascalCase()}}Facade>((ref) {
  final {{module_name.camelCase()}}Repository = ref.read({{module_name.camelCase()}}RepositoryProvider);
  return {{module_name.pascalCase()}}Facade(
{{module_name.camelCase()}}Repository: {{module_name.camelCase()}}Repository,
  );
});


final class {{module_name.pascalCase()}}Facade extends BaseRepository {
  {{module_name.pascalCase()}}Facade({ required this.{{module_name.camelCase()}}Repository}) : super();


final I{{module_name.pascalCase()}}Repository {{module_name.camelCase()}}Repository;


  Future<ApiResult<dynamic>> example(Params params) async {
  return toApiResult(() => {{module_name.camelCase()}}Repository.example(params));
  }

}