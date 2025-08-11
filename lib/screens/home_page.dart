import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zil_money/screens/user_detail_screen.dart';

import '../repositories/user_repository.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: userAsync.when(
        error: (e, _) => Center(child: Text('$e')),
        loading: () => Center(child: CircularProgressIndicator()),
        data: (users) => RefreshIndicator(
          onRefresh: () async => ref.invalidate(userProvider),
          child: ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => UserDetailScreen(userId: user.id)),
                    );
                  },
                  tileColor: Colors.grey,
                  title: Text(user.name),
                  subtitle: Column(
                    spacing: 5,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text(user.email), Text(user.phone)],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
