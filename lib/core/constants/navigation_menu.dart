import 'package:flutter/material.dart';

import '../../shared/models/navigation_item.dart';

class NavigationMenu {
  NavigationMenu._();

  static const List<NavigationItem> items = [
    NavigationItem(
      title: 'Dashboard',
      icon: Icons.dashboard_rounded,
      route: '/dashboard',
    ),

    NavigationItem(
      title: 'Masters',
      icon: Icons.folder_open_rounded,
      route: '/masters',
      children: [
        NavigationItem(
          title: 'Customers',
          icon: Icons.people_outline,
          route: '/masters/customers',
        ),
        NavigationItem(
          title: 'Vendors',
          icon: Icons.storefront_outlined,
          route: '/masters/vendors',
        ),
        NavigationItem(
          title: 'Employees',
          icon: Icons.badge_outlined,
          route: '/masters/employees',
        ),
        NavigationItem(
          title: 'Items',
          icon: Icons.inventory_2_outlined,
          route: '/masters/items',
        ),
        NavigationItem(
          title: 'Warehouses',
          icon: Icons.warehouse_outlined,
          route: '/masters/warehouses',
        ),
      ],
    ),

    NavigationItem(
      title: 'Sales',
      icon: Icons.shopping_cart_outlined,
      route: '/sales',
      children: [
        NavigationItem(
          title: 'Quotation',
          icon: Icons.description_outlined,
          route: '/sales/quotation',
        ),
        NavigationItem(
          title: 'Sales Order',
          icon: Icons.receipt_long_outlined,
          route: '/sales/order',
        ),
        NavigationItem(
          title: 'Invoice',
          icon: Icons.request_page_outlined,
          route: '/sales/invoice',
        ),
        NavigationItem(
          title: 'Sales Return',
          icon: Icons.assignment_return_outlined,
          route: '/sales/return',
        ),
      ],
    ),

    NavigationItem(
  title: 'Purchase',
  icon: Icons.shopping_bag_outlined,
  route: '/purchase',
  children: [
    NavigationItem(
      title: 'Purchase Order',
      icon: Icons.shopping_basket_outlined,
      route: '/purchase/order',
    ),
    NavigationItem(
      title: 'GRN',
      icon: Icons.move_to_inbox_outlined,
      route: '/purchase/grn',
    ),
    NavigationItem(
      title: 'Purchase Invoice',
      icon: Icons.receipt_outlined,
      route: '/purchase/invoice',
    ),

    // 👇 Ye naya add karo
    NavigationItem(
      title: 'Purchase Return',
      icon: Icons.assignment_return_outlined,
      route: '/purchase/return',
    ),
  ],
),

    NavigationItem(
      title: 'Inventory',
      icon: Icons.inventory_2_outlined,
      route: '/inventory',
      children: [
        NavigationItem(
          title: 'Stock',
          icon: Icons.inventory_outlined,
          route: '/inventory/stock',
        ),
        NavigationItem(
          title: 'Stock Transfer',
          icon: Icons.compare_arrows_outlined,
          route: '/inventory/transfer',
        ),
        NavigationItem(
          title: 'Adjustment',
          icon: Icons.tune_outlined,
          route: '/inventory/adjustment',
        ),
      ],
    ),

    NavigationItem(
      title: 'Accounting',
      icon: Icons.account_balance_wallet_outlined,
      route: '/accounting',
    ),

    NavigationItem(
      title: 'Ledgers',
      icon: Icons.menu_book_outlined,
      route: '/ledgers',
      children: [
        NavigationItem(
          title: 'Customer Ledger',
          icon: Icons.person_outline,
          route: '/ledgers/customer',
        ),
        NavigationItem(
          title: 'Vendor Ledger',
          icon: Icons.store_outlined,
          route: '/ledgers/vendor',
        ),
        NavigationItem(
          title: 'General Ledger',
          icon: Icons.book_outlined,
          route: '/ledgers/general',
        ),
        NavigationItem(
          title: 'Cash Book',
          icon: Icons.payments_outlined,
          route: '/ledgers/cash',
        ),
        NavigationItem(
          title: 'Bank Book',
          icon: Icons.account_balance_outlined,
          route: '/ledgers/bank',
        ),
      ],
    ),

    NavigationItem(
      title: 'CRM',
      icon: Icons.people_alt_outlined,
      route: '/crm',
    ),

    NavigationItem(
      title: 'HRMS',
      icon: Icons.badge_outlined,
      route: '/hrms',
    ),

    NavigationItem(
      title: 'Reports',
      icon: Icons.bar_chart_outlined,
      route: '/reports',
    ),

    NavigationItem(
      title: 'Settings',
      icon: Icons.settings_outlined,
      route: '/settings',
    ),
  ];
}