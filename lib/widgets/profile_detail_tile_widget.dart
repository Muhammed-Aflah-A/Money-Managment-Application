import 'package:flutter/material.dart';

class ProfileDetailTileWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onEdit;

  const ProfileDetailTileWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: onEdit != null
          ? IconButton(icon: const Icon(Icons.edit), onPressed: onEdit)
          : null,
    );
  }
}
