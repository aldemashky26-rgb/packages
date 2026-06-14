import 'package:mason/mason.dart';

void run(HookContext context) {
  final package = context.vars['package'] as String;
  final modulesList = context.vars['modules'] as List;
  
  // Parse modules
  final modules = modulesList.map((m) => m.toString().trim()).toList();
  final hasAll = modules.contains('all');
  
  // Set package flags
  context.vars['is_core'] = package == 'core';
  context.vars['is_network'] = package == 'network';
  
  if (package == 'core') {
    // Core package modules
    context.vars['has_router'] = hasAll || modules.contains('router');
    context.vars['has_storage'] = hasAll || modules.contains('storage');
    context.vars['has_localization'] = hasAll || modules.contains('localization');
  } else if (package == 'network') {
    // Network package always generates both providers
    context.vars['has_network'] = true;
    context.vars['has_connectivity'] = true;
  }
  
  // Log what will be generated
  final logger = context.logger;
  logger.info('Generating providers for: $package');
  
  if (package == 'core') {
    if (context.vars['has_router'] == true) {
      logger.info('  ✓ Router providers');
    }
    if (context.vars['has_storage'] == true) {
      logger.info('  ✓ Storage providers');
    }
    if (context.vars['has_localization'] == true) {
      logger.info('  ✓ Localization providers');
    }
  } else if (package == 'network') {
    logger.info('  ✓ Network client providers');
    logger.info('  ✓ Connectivity providers');
  }
}
