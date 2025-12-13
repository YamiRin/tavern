import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';
import 'login_screen.dart';
import 'table_list_screen.dart';
import 'admin_screen.dart';
import 'kitchen_screen.dart';

class HomeRedirectScreen extends StatelessWidget {
  const HomeRedirectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();

    if (userProvider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final user = userProvider.user;
    if (user == null) {
      return const LoginScreen();
    }

    switch (user.role) {
      case 'admin':
        return const AdminScreen();
      case 'waiter':
        return const TableListScreen();
      case 'kitchen':
        return const KitchenScreen();
      default:
        return const LoginScreen();
    }
  }
}