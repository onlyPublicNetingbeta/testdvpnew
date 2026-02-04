import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'presentation/screens/user_list_screen.dart';
import 'presentation/providers/user_provider.dart';
import 'data/datasources/user_local_datasource.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final local = UserLocalDataSource(prefs);

  runApp(
    ProviderScope(
      overrides: [
        userProvider.overrideWith((ref) => UserNotifier(local)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Manager',
      home: const UserListScreen(),
    );
  }
}
