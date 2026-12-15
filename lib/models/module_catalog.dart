import 'package:flutter/material.dart';
import 'package:erp_mobile/views/human_resources/human_resources_screen.dart';
import 'package:erp_mobile/views/inventory/inventory_screen.dart';
import 'package:erp_mobile/views/sales/sales_screen.dart';
import 'package:erp_mobile/views/purchasing/purchasing_screen.dart';
import 'package:erp_mobile/views/finance/finance_screen.dart';
import 'package:erp_mobile/views/projects/projects_screen.dart';
import 'package:erp_mobile/views/warehouse/warehouse_screen.dart';
import 'package:erp_mobile/views/manufacturing/manufacturing_screen.dart';
import 'package:erp_mobile/views/reports/reports_screen.dart';
import 'package:erp_mobile/views/approvals/approvals_screen.dart';
import 'package:erp_mobile/views/notifications/notifications_screen.dart';
import 'package:erp_mobile/views/settings/settings_screen.dart';

class ErpModule {
  const ErpModule(this.title, this.icon, this.subtitle, this.screen);
  final String title;
  final IconData icon;
  final String subtitle;
  final Widget screen;
}

const erpModules = <ErpModule>[
    ErpModule('Human Resources', Icons.people_outline_rounded, 'Employees, leave, payroll', HumanResourcesScreen()),
    ErpModule('Inventory', Icons.inventory_2_outlined, 'Products and stock', InventoryScreen()),
    ErpModule('Sales & CRM', Icons.shopping_cart_outlined, 'Customers and orders', SalesScreen()),
    ErpModule('Purchasing', Icons.local_shipping_outlined, 'Vendors and POs', PurchasingScreen()),
    ErpModule('Finance', Icons.account_balance_wallet_outlined, 'Accounting and expenses', FinanceScreen()),
    ErpModule('Projects', Icons.folder_copy_outlined, 'Tasks and milestones', ProjectsScreen()),
    ErpModule('Warehouse', Icons.warehouse_outlined, 'Locations and transfers', WarehouseScreen()),
    ErpModule('Manufacturing', Icons.precision_manufacturing_outlined, 'Production workflows', ManufacturingScreen()),
    ErpModule('Reports', Icons.bar_chart_rounded, 'Insights and exports', ReportsScreen()),
    ErpModule('Approvals', Icons.fact_check_outlined, 'Review requests', ApprovalsScreen()),
    ErpModule('Notifications', Icons.notifications_none_rounded, 'Alerts and updates', NotificationsScreen()),
    ErpModule('Settings', Icons.settings_outlined, 'Company preferences', SettingsScreen()),
];
