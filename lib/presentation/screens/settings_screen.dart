import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/utils/calorie_calculator.dart';
import '../../data/local/preference_manager.dart';
import '../../data/models/user_data.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  String _activityLevel = 'Sedentary';
  String _gender = 'Male';
  String _goal = 'Maintain Weight';
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadThemePreference();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final preferenceManager = PreferenceManager(prefs);
    final userData = preferenceManager.getUserData();
    if (userData != null) {
      _weightController.text = userData.weight.toString();
      _heightController.text = userData.height.toString();
      _ageController.text = userData.age.toString();
      _activityLevel = userData.activityLevel;
      _gender = userData.gender;
      _goal = userData.goal;
    }
  }

  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('is_dark_mode') ?? false;
    });
  }

  Future<void> _saveUserData() async {
    if (_formKey.currentState!.validate()) {
      final weight = double.parse(_weightController.text);
      final height = double.parse(_heightController.text);
      final age = int.parse(_ageController.text);

      final maintenanceCalories = CalorieCalculator.fallbackEstimateCalories(
        weight: weight,
        height: height,
        age: age,
        activityLevel: _activityLevel,
        gender: _gender,
      );

      final adjustedCalories = CalorieCalculator.calculateCaloriesBasedOnGoal(
        maintenanceCalories: maintenanceCalories,
        goal: _goal,
      );

      final macroGoals = CalorieCalculator.calculateMacroGoals(
        calories: adjustedCalories,
        goal: _goal,
      );

      final userData = UserData(
        weight: weight,
        height: height,
        age: age,
        activityLevel: _activityLevel,
        gender: _gender,
        goal: _goal,
        estimatedCalories: adjustedCalories,
        proteinGoal: macroGoals['protein']!,
        fatGoal: macroGoals['fat']!,
        carbsGoal: macroGoals['carbs']!,
      );

      final prefs = await SharedPreferences.getInstance();
      final preferenceManager = PreferenceManager(prefs);
      await preferenceManager.saveUserData(userData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('User data saved successfully!')),
        );
      }
    }
  }

  void _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
    await prefs.setBool('is_dark_mode', _isDarkMode);
    // Note: Theme change requires app restart or theme mode update
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text('User Information', style: Theme.of(context).textTheme.headlineSmall),
              SizedBox(height: 16),
              TextFormField(
                controller: _weightController,
                decoration: InputDecoration(labelText: 'Weight (kg)'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Please enter weight' : null,
              ),
              TextFormField(
                controller: _heightController,
                decoration: InputDecoration(labelText: 'Height (cm)'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Please enter height' : null,
              ),
              TextFormField(
                controller: _ageController,
                decoration: InputDecoration(labelText: 'Age'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Please enter age' : null,
              ),
              DropdownButtonFormField<String>(
                initialValue: _gender,
                decoration: InputDecoration(labelText: 'Gender'),
                items: ['Male', 'Female'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _gender = value ?? 'Male'),
                validator: (value) => value == null ? 'Please select gender' : null,
              ),
              DropdownButtonFormField<String>(
                initialValue: _activityLevel,
                decoration: InputDecoration(labelText: 'Activity Level'),
                items: ['Sedentary', 'Light', 'Moderate', 'Active', 'Very Active'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _activityLevel = value ?? 'Sedentary'),
                validator: (value) => value == null ? 'Please select activity level' : null,
              ),
              DropdownButtonFormField<String>(
                initialValue: _goal,
                decoration: InputDecoration(labelText: 'Goal'),
                items: ['Weight Loss', 'Maintain Weight', 'Muscle Gain'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) => setState(() => _goal = value ?? 'Maintain Weight'),
                validator: (value) => value == null ? 'Please select goal' : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveUserData,
                child: Text('Save User Data'),
              ),
              SizedBox(height: 32),
              Text('App Settings', style: Theme.of(context).textTheme.headlineSmall),
              SizedBox(height: 16),
              SwitchListTile(
                title: Text('Dark Mode'),
                value: _isDarkMode,
                onChanged: (value) => _toggleTheme(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}