import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/item_controller.dart';
import '../models/item.dart';
import '../controllers/category_controller.dart';

class ItemFormScreen extends StatefulWidget {
  final Item? item;
  const ItemFormScreen({super.key, this.item});

  @override
  State<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends State<ItemFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _stockCtrl = TextEditingController();
  int? _selectedCategory;

  final itemController = Get.find<ItemController>();
  final categoryController = Get.put(CategoryController());

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      _nameCtrl.text = widget.item!.name;
      _priceCtrl.text = widget.item!.price.toString();
      _stockCtrl.text = widget.item!.stock.toString();
      _selectedCategory = widget.item!.categoryId;
    } else if (categoryController.categories.isNotEmpty) {
      _selectedCategory = categoryController.categories.first.id;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.item == null ? "Add Item" : "Edit Item")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: "Name"), validator: (v) => v!.isEmpty ? "Enter name" : null),
              const SizedBox(height: 16),
              Obx(() {
                return DropdownButtonFormField<int>(
                  value: _selectedCategory,
                  decoration: const InputDecoration(labelText: "Category"),
                  items: categoryController.categories.map((cat) => DropdownMenuItem(
                    value: cat.id,
                    child: Text(cat.name),
                  )).toList(),
                  onChanged: (val) => setState(() => _selectedCategory = val),
                  validator: (v) => v == null ? "Select category" : null,
                );
              }),
              const SizedBox(height: 16),
              TextFormField(controller: _priceCtrl, decoration: const InputDecoration(labelText: "Price"), keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? "Enter price" : null),
              const SizedBox(height: 16),
              TextFormField(controller: _stockCtrl, decoration: const InputDecoration(labelText: "Stock"), keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? "Enter stock" : null),
              const SizedBox(height: 24),
              Obx(() => ElevatedButton(
                onPressed: itemController.isLoading.value ? null : () async {
                  if (_formKey.currentState!.validate()) {
                    if (widget.item == null) {
                      await itemController.addItem(_nameCtrl.text, _selectedCategory!, double.parse(_priceCtrl.text), int.parse(_stockCtrl.text));
                    } else {
                      await itemController.updateItem(widget.item!.id!, _nameCtrl.text, _selectedCategory!, double.parse(_priceCtrl.text), int.parse(_stockCtrl.text));
                    }
                    Get.back();
                  }
                },
                child: itemController.isLoading.value ? const CircularProgressIndicator(color: Colors.white) : Text(widget.item == null ? "Add" : "Update"),
              )),
            ],
          ),
        ),
      ),
    );
  }
}
