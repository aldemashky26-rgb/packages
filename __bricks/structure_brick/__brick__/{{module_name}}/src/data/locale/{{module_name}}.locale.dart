
import 'package:flutter_riverpod/flutter_riverpod.dart';

final {{module_name.camelCase()}}LocaleProvider = Provider.autoDispose<{{module_name.pascalCase()}}Locale>((ref) {
  return {{module_name.pascalCase()}}Locale();
});

final class {{module_name.pascalCase()}}Locale {
  {{module_name.pascalCase()}}Locale();
}