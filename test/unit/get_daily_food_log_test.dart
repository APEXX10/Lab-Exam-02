import 'package:ai_scan_calorie/domain/entities/food_item.dart';
import 'package:ai_scan_calorie/domain/repositories/food_repository.dart';
import 'package:ai_scan_calorie/domain/usecases/get_daily_food_log.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFoodRepository extends Mock implements FoodRepository {}

void main() {
  late GetDailyFoodLog usecase;
  late MockFoodRepository mockRepository;

  setUp(() {
    mockRepository = MockFoodRepository();
    usecase = GetDailyFoodLog(mockRepository);
  });

  setUpAll(() {
    registerFallbackValue(FoodItem(
      id: '1',
      name: 'Apple',
      calories: 100,
      protein: 1,
      carbs: 25,
      fat: 0,
      quantity: 100,
      timestamp: DateTime.now(),
    ));
  });

  final tDate = DateTime(2023, 1, 1);
  final tFoodItems = [
    FoodItem(
      id: '1',
      name: 'Apple',
      calories: 100,
      protein: 1,
      carbs: 25,
      fat: 0,
      quantity: 100,
      timestamp: tDate,
    ),
  ];

  test('should get daily food log from repository', () async {
    when(() => mockRepository.getDailyFoodLog(tDate)).thenAnswer((_) async => tFoodItems);
    final result = await usecase(tDate);
    expect(result, tFoodItems);
    verify(() => mockRepository.getDailyFoodLog(tDate));
    verifyNoMoreInteractions(mockRepository);
  });
}