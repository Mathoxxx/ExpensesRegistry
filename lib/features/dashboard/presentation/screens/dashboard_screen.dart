import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Expenses Registry', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(leading: const Icon(Icons.dashboard), title: const Text('Dashboard'), onTap: () { Navigator.pop(context); context.go('/'); }),
            ListTile(leading: const Icon(Icons.account_balance), title: const Text('Accounts'), onTap: () { Navigator.pop(context); context.push('/accounts'); }),
            ListTile(leading: const Icon(Icons.category), title: const Text('Categories'), onTap: () { Navigator.pop(context); context.push('/categories'); }),
          ],
        ),
      ),
      body: const Center(child: Text('Dashboard Analytics Here')),
      floatingActionButton: FloatingActionButton(onPressed: () => context.push('/add-transaction'), child: const Icon(Icons.add)),
    );
  }
}
