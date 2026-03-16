import '../entities/food_item.dart';
import '../repositories/food_repository.dart';

class GetDailyFoodLog {
  final FoodRepository repository;

  GetDailyFoodLog(this.repository);

  Future<List<FoodItem>> call(DateTime date) {
    return repository.getDailyFoodLog(date);
  }
}
