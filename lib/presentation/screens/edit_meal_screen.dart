import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/food_item.dart';
import '../cubit/food_log_cubit.dart';

class EditMealScreen extends StatefulWidget {
  final FoodItem meal;

  const EditMealScreen({
    super.key,
    required this.meal,
  });

  @override
  State<EditMealScreen> createState() => _EditMealScreenState();
}

class _EditMealScreenState extends State<EditMealScreen> {
  final _formKey = GlobalKey<FormState>();
  late FoodItem editableMeal;

  late final TextEditingController _nameController;
  late final TextEditingController _caloriesController;
  late final TextEditingController _proteinController;
  late final TextEditingController _carbsController;
  late final TextEditingController _fatController;
  late final TextEditingController _quantityController;

  @override
  void initState() {
    super.initState();
    editableMeal = widget.meal;

    _nameController = TextEditingController(text: editableMeal.name);
    _caloriesController = TextEditingController(text: editableMeal.calories.toStringAsFixed(1));
    _proteinController = TextEditingController(text: editableMeal.protein.toStringAsFixed(1));
    _carbsController = TextEditingController(text: editableMeal.carbs.toStringAsFixed(1));
    _fatController = TextEditingController(text: editableMeal.fat.toStringAsFixed(1));
    _quantityController = TextEditingController(text: editableMeal.quantity.toStringAsFixed(1));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _saveMeal(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    context.read<FoodLogCubit>().updateMeal(editableMeal);
    Navigator.pop(context); // Close the edit screen
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Required';
    }
    return null;
  }

  String? _numberValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Required';
    }
    if (double.tryParse(value) == null) {
      return 'Must be a number';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Meal'),
        actions: [
          TextButton(
            onPressed: () => _saveMeal(context),
            child: Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Meal Name'),
                controller: _nameController,
                validator: _requiredValidator,
                onChanged: (value) =>
                    editableMeal = editableMeal.copyWith(name: value),
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Calories (kcal)'),
                keyboardType: TextInputType.number,
                controller: _caloriesController,
                validator: _numberValidator,
                onChanged: (value) =>
                    editableMeal = editableMeal.copyWith(calories: double.tryParse(value) ?? 0.0),
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Protein (g)'),
                keyboardType: TextInputType.number,
                controller: _proteinController,
                validator: _numberValidator,
                onChanged: (value) =>
                    editableMeal = editableMeal.copyWith(protein: double.tryParse(value) ?? 0.0),
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Carbs (g)'),
                keyboardType: TextInputType.number,
                controller: _carbsController,
                validator: _numberValidator,
                onChanged: (value) =>
                    editableMeal = editableMeal.copyWith(carbs: double.tryParse(value) ?? 0.0),
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Fat (g)'),
                keyboardType: TextInputType.number,
                controller: _fatController,
                validator: _numberValidator,
                onChanged: (value) =>
                    editableMeal = editableMeal.copyWith(fat: double.tryParse(value) ?? 0.0),
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Quantity (g)'),
                keyboardType: TextInputType.number,
                controller: _quantityController,
                validator: _numberValidator,
                onChanged: (value) =>
                    editableMeal = editableMeal.copyWith(quantity: double.tryParse(value) ?? 0.0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}