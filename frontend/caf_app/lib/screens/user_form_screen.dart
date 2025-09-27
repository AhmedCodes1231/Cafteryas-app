import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';
import '../models/user.dart';

class UserFormScreen extends StatefulWidget {
  final User? user;
  const UserFormScreen({super.key, this.user});

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _role = 'staff';

  final userController = Get.find<UserController>();

  @override
  void initState() {
    super.initState();
    if (widget.user != null) {
      _nameCtrl.text = widget.user!.name;
      _emailCtrl.text = widget.user!.email;
      _role = widget.user!.role!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.user == null ? "Add User" : "Edit User")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: "Name"), validator: (v) => v!.isEmpty ? "Enter name" : null),
              const SizedBox(height: 16),
              TextFormField(controller: _emailCtrl, decoration: const InputDecoration(labelText: "Email"), validator: (v) => v!.isEmpty ? "Enter email" : null),
              const SizedBox(height: 16),
              if (widget.user == null)
                TextFormField(controller: _passwordCtrl, decoration: const InputDecoration(labelText: "Password"), obscureText: true, validator: (v) => v!.isEmpty ? "Enter password" : null),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _role,
                items: const [
                  DropdownMenuItem(value: 'manager', child: Text('Manager')),
                  DropdownMenuItem(value: 'staff', child: Text('Staff')),
                ],
                onChanged: (val) => setState(() => _role = val!),
                decoration: const InputDecoration(labelText: "Role"),
              ),
              const SizedBox(height: 24),
              Obx(() => ElevatedButton(
                onPressed: userController.isLoading.value ? null : () {
                  if (_formKey.currentState!.validate()) {
                    if (widget.user == null) {
                      userController.addUser(_nameCtrl.text, _emailCtrl.text, _role, _passwordCtrl.text);
                    } else {
                      userController.updateUser(widget.user!.id!, _nameCtrl.text, _emailCtrl.text, _role);
                    }
                    Get.back();
                  }
                },
                child: userController.isLoading.value ? const CircularProgressIndicator(color: Colors.white) : Text(widget.user == null ? "Add" : "Update"),
              )),
            ],
          ),
        ),
      ),
    );
  }
}
