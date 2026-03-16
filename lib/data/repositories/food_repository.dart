import 'dart:convert';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/food_item.dart';
import '../../domain/repositories/food_repository.dart';
import '../services/food_service.dart';

class FoodRepositoryImpl implements FoodRepository {
  final FoodService _foodService;
  final SharedPreferences _prefs;
  
  FoodRepositoryImpl(this._foodService, this._prefs);

  @override
  Future<List<FoodItem>> getDailyFoodLog(DateTime date) async {
    final String key = 'food_log_${date.toIso8601String().split('T')[0]}';
    final String? storedData = _prefs.getString(key);
    
    if (storedData != null) {
      final List<dynamic> jsonList = json.decode(storedData);
      return jsonList.map((json) => FoodItem.fromJson(json)).toList();
    }
    return [];
  }

  @override
  Future<void> addFoodItem(FoodItem item) async {
    final String key = 'food_log_${item.timestamp.toIso8601String().split('T')[0]}';
    List<FoodItem> currentLog = await getDailyFoodLog(item.timestamp);
    currentLog.add(item);
    
    await _prefs.setString(
      key,
      json.encode(currentLog.map((item) => item.toJson()).toList()),
    );
  }

  @override
  Future<Either<String, FoodItem>> detectFoodFromImage(Uint8List imageBytes) async {
    return await _foodService.detectFoodAndCalories(imageBytes);
  }

  @override
  Future<void> deleteFoodItem(FoodItem item) async {
    final String key = 'food_log_${item.timestamp.toIso8601String().split('T')[0]}';
    List<FoodItem> currentLog = await getDailyFoodLog(item.timestamp);
    currentLog.removeWhere((existingItem) => existingItem.id == item.id);

    await _prefs.setString(
      key,
      json.encode(currentLog.map((item) => item.toJson()).toList()),
    );
  }

  @override
  Future<void> updateFoodItem(FoodItem item) async {
    final String key = 'food_log_${item.timestamp.toIso8601String().split('T')[0]}';
    List<FoodItem> currentLog = await getDailyFoodLog(item.timestamp);
    final index = currentLog.indexWhere((existingItem) => existingItem.id == item.id);

    if (index != -1) {
      currentLog[index] = item;
      await _prefs.setString(
        key,
        json.encode(currentLog.map((item) => item.toJson()).toList()),
      );
    }
  }
}