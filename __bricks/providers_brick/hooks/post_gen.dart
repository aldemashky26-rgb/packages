import 'dart:io';
import 'package:mason/mason.dart';

void run(HookContext context) {
  final logger = context.logger;
  final package = context.vars['package'] as String;
  
  // Clean up directories that shouldn't exist
  // We do this here because we removed the conditional naming from folders for Windows support
  _cleanupDirectory(
    'localization',
    context.vars['has_localization'] != true,
    logger,
  );
  
  _cleanupDirectory(
    'router',
    context.vars['has_router'] != true,
    logger,
  );
  
  _cleanupDirectory(
    'storage',
    context.vars['has_storage'] != true,
    logger,
  );
  
  _cleanupDirectory(
    'network',
    context.vars['is_network'] != true,
    logger,
  );

  logger.success('Providers generated successfully! ✨');
  logger.info('');
  logger.info('Next steps:');
  logger.info('');
  logger.info('1. Run code generation:');
  logger.info('   dart run build_runner build --delete-conflicting-outputs');
  logger.info('');
  
  if (package == 'core') {
    logger.info('2. Wire up router in main.dart:');
    logger.info('   - Initialize NavigationService.navigatorKey = navigatorKey');
    logger.info('   - Use MaterialApp.router with router provider');
    logger.info('');
    logger.info('3. Wire up localization in main.dart:');
    logger.info('   - Watch currentLocaleProvider');
    logger.info('   - Set locale and localizationsDelegates');
  } else if (package == 'network') {
    logger.info('2. Configure network settings:');
    logger.info('   - Update API base URL in network_providers.dart');
    logger.info('   - Implement tokenGetter if you have authentication');
    logger.info('   - Implement localeGetter if you have localization');
    logger.info('');
    logger.info('3. Load environment variables (optional):');
    logger.info('   - Create .env file with API_BASE_URL, API_TIMEOUT');
    logger.info('   - Load in main.dart: await dotenv.load(fileName: ".env")');
  }
  
  logger.info('');
  logger.info('For detailed setup instructions, see:');
  logger.info('  packages/$package/SETUP.md');
}

void _cleanupDirectory(String path, bool shouldDelete, Logger logger) {
  if (shouldDelete) {
    final dir = Directory(path);
    if (dir.existsSync()) {
      try {
        dir.deleteSync(recursive: true);
      } catch (_) {
        // Ignore errors if directory is busy or already gone
      }
    }
  }
}
