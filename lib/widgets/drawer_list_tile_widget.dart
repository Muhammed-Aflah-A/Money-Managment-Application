import 'package:flutter/material.dart';

class DrawerListTileWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final bool showArrow;
  final Color? textColor;
  final Color? iconColor;

  const DrawerListTileWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.showArrow = true,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: TextStyle(color: textColor)),
      trailing: showArrow ? const Icon(Icons.arrow_forward_ios) : null,
      onTap: onTap,
    );
  }
}
