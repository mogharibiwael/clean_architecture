import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'api.dart';

final apiProvider = Provider<Api>((ref) {
  return Api();
});