import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/category_controller.dart';
import '../models/category.dart';

class CategoryFormScreen extends StatefulWidget {
  final Category? category;
  const CategoryFormScreen({super.key, this.category});

  @override
  State<CategoryFormScreen> createState() => _CategoryFormScreenState();
}

class _CategoryFormScreenState extends State<CategoryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final controller = Get.find<CategoryController>();

  @override
  void initState() {
    super.initState();
    if (widget.category != null) {
      _nameCtrl.text = widget.category!.name;
      _descCtrl.text = widget.category!.description ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category == null ? "Add Category" : "Edit Category")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: "Name"), validator: (v) => v!.isEmpty ? "Enter name" : null),
              const SizedBox(height: 16),
              TextFormField(controller: _descCtrl, decoration: const InputDecoration(labelText: "Description"), maxLines: 3),
              const SizedBox(height: 24),
              Obx(() => ElevatedButton(
                    onPressed: controller.isLoading.value ? null : () async {
                      if (_formKey.currentState!.validate()) {
                        if (widget.category == null) {
                          await controller.addCategory(_nameCtrl.text, _descCtrl.text);
                        } else {
                          await controller.updateCategory(widget.category!.id!, _nameCtrl.text, _descCtrl.text);
                        }
                        Get.back();
                      }
                    },
                    child: controller.isLoading.value ? const CircularProgressIndicator(color: Colors.white) : Text(widget.category == null ? "Add" : "Update"),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
