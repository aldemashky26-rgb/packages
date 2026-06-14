import 'router_configs.dart';

/// Handles navigation errors and determines their type
class NavExceptionHandler {
  /// Determines the type of navigation error
  NavErrorType determineErrorType(Object error) {
    if (error is NavException) {
      return error.type;
    }
    
    // Check for common error patterns
    final errorString = error.toString().toLowerCase();
    
    if (errorString.contains('not found') || 
        errorString.contains('404') ||
        errorString.contains('no route')) {
      return NavErrorType.notFound;
    }
    
    if (errorString.contains('auth') || 
        errorString.contains('unauthorized') ||
        errorString.contains('401')) {
      return NavErrorType.authenticationRequired;
    }
    
    return NavErrorType.unknown;
  }
}
