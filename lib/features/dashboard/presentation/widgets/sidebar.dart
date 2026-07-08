import 'package:flutter/material.dart';

import '../../../../core/constants/navigation_menu.dart';
import '../../../../shared/models/navigation_item.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          right: BorderSide(
            color: Colors.grey.shade300,
          ),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),

          /// Logo
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: 36,
                  height: 36,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    "SushFyn ERP",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: NavigationMenu.items.length,
              itemBuilder: (context, index) {
                return NavigationMenuTile(
                  item: NavigationMenu.items[index],
                );
              },
            ),
          ),

          const Divider(height: 1),

          const Padding(
            padding: EdgeInsets.all(18),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  child: Icon(Icons.person),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Administrator",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NavigationMenuTile extends StatelessWidget {
  final NavigationItem item;

  const NavigationMenuTile({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    if (!item.hasChildren) {
      return ListTile(
        leading: Icon(item.icon),
        title: Text(item.title),
        onTap: () {
          // TODO: GoRouter Navigation
        },
      );
    }

    return ExpansionTile(
      leading: Icon(item.icon),
      title: Text(item.title),
      children: item.children.map((child) {
        return ListTile(
          contentPadding: const EdgeInsets.only(left: 55),
          leading: Icon(
            child.icon,
            size: 18,
          ),
          title: Text(child.title),
          onTap: () {
            // TODO: GoRouter Navigation
          },
        );
      }).toList(),
    );
  }
}