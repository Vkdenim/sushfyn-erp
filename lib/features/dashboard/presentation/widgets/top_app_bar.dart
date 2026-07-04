import 'package:flutter/material.dart';

class DashboardTopAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DashboardTopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text("SushFyn ERP"),
      centerTitle: false,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}