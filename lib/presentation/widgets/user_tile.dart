import 'package:flutter/material.dart';
import '../../domain/entities/user_entity.dart';

class UserTile extends StatelessWidget {
  final UserEntity user;
  final VoidCallback? onTap;

  const UserTile({
    super.key,
    required this.user,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: Key('user_tile_${user.id}'),
      title: Text(
        '${user.name} ${user.lastName}',
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(user.email),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
