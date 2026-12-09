import 'app_exception.dart';

/// Runs a backend call and turns any failure into an [AppException].
Future<T> guard<T>(Future<T> Function() call) async {
  try {
    return await call();
  } catch (error) {
    throw AppException.from(error);
  }
}
