import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/user_repository.dart';

class UserDetailScreen extends ConsumerWidget {
  final int userId;
  const UserDetailScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userByIdProvider(userId));
    return Scaffold(
      appBar: AppBar(title: Text('User detail')),
      body: userAsync.when(
        data: (data) => Column(
          children: [Text(data.name), Text(data.email), Text(data.phone), Text(data.website)],
        ),
        error: (e, _) => Center(child: Text('$e')),
        loading: () => CircularProgressIndicator(),
      ),
    );
  }
}
