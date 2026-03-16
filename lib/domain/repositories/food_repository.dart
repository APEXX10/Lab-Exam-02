import 'dart:typed_data';

import 'package:dartz/dartz.dart';

import '../entities/food_item.dart';

abstract class FoodRepository {
  Future<List<FoodItem>> getDailyFoodLog(DateTime date);
  Future<void> addFoodItem(FoodItem item);
  Future<void> updateFoodItem(FoodItem item);
  Future<void> deleteFoodItem(FoodItem item);
  Future<Either<String, FoodItem>> detectFoodFromImage(Uint8List imageBytes);
}
