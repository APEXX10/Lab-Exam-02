import 'package:ai_scan_calorie/domain/entities/food_item.dart';
import 'package:ai_scan_calorie/domain/repositories/food_repository.dart';
import 'package:ai_scan_calorie/presentation/cubit/food_log_cubit.dart';
import 'package:ai_scan_calorie/presentation/screens/edit_meal_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockFoodRepository extends Mock implements FoodRepository {}

void main() {
  late FoodItem tMeal;
  late FoodLogCubit cubit;

  setUp(() {
    tMeal = FoodItem(
      id: '1',
      name: 'Apple',
      calories: 100,
      protein: 1,
      carbs: 25,
      fat: 0,
      quantity: 100,
      timestamp: DateTime.now(),
    );

    final mockRepo = _MockFoodRepository();
    when(() => mockRepo.getDailyFoodLog(any())).thenAnswer((_) async => []);
    cubit = FoodLogCubit(mockRepo);
  });

  Widget buildTestableWidget() {
    return MaterialApp(
      home: BlocProvider.value(
        value: cubit,
        child: EditMealScreen(meal: tMeal),
      ),
    );
  }

  testWidgets('should show form fields', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestableWidget());
    expect(find.byType(TextFormField), findsNWidgets(6));
  });

  testWidgets('should validate form', (WidgetTester tester) async {
    await tester.pumpWidget(buildTestableWidget());
    await tester.enterText(find.byType(TextFormField).first, '');
    await tester.tap(find.text('Save'));
    await tester.pump();
    expect(find.text('Required'), findsOneWidget);
  });
}