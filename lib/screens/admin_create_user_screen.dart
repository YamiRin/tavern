import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'package:go_router/go_router.dart';


class AdminCreateUserScreen extends StatefulWidget {
  const AdminCreateUserScreen({super.key});

  @override
  State<AdminCreateUserScreen> createState() =>
      _AdminCreateUserScreenState();
}

class _AdminCreateUserScreenState extends State<AdminCreateUserScreen> {
  final _formKey = GlobalKey<FormState>();

  String _username = '';
  String _password = '';
  String _role = 'waiter';

  @override
  Widget build(BuildContext context) {
    final userProvider = context.read<UserProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Create User')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Username'),
                validator: (v) =>
                    v!.isEmpty ? 'Required' : null,
                onSaved: (v) => _username = v!,
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Password'),
                validator: (v) =>
                    v!.isEmpty ? 'Required' : null,
                onSaved: (v) => _password = v!,
              ),
              DropdownButtonFormField<String>(
                value: _role,
                items: const [
                  DropdownMenuItem(
                      value: 'waiter', child: Text('Waiter')),
                  DropdownMenuItem(
                      value: 'kitchen', child: Text('Kitchen')),
                  DropdownMenuItem(
                      value: 'admin', child: Text('Admin')),
                ],
                onChanged: (v) => setState(() => _role = v!),
                decoration:
                    const InputDecoration(labelText: 'Role'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  _formKey.currentState!.save();

                  await userProvider.createUser(
                    username: _username,
                    password: _password,
                    role: _role,
                  );

                  if (!mounted) return;
                  GoRouter.of(context).go('/admin');
                },
                child: const Text('CREATE USER'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}