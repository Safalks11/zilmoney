import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/user_model.dart';
import '../services/api_service/api_service.dart';

final userProvider = FutureProvider<List<User>>((ref) async {
  final user = await ApiService().getUsers();
  return user;
});

final userByIdProvider = FutureProvider.family<User, int>((ref, id) async {
  final user = await ApiService().getUserById(id);
  return user;
});
