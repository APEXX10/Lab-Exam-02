import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/repositories/food_repository.dart';
import 'data/services/food_service.dart';
import 'domain/repositories/food_repository.dart' as domain;
import 'presentation/cubit/food_log_cubit.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/main_screen.dart';
import 'presentation/screens/settings_screen.dart';

Future<void> _loadEnvironmentFile() async {
  try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    debugPrint('Error loading .env file: $e');
    // Provide a fallback or handle error as needed
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _loadEnvironmentFile();
  
  // Initialize SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  final isDarkMode = prefs.getBool('is_dark_mode') ?? false;

  // Initialize services and repositories
  final foodService = FoodService();
  final domain.FoodRepository foodRepository =
      FoodRepositoryImpl(foodService, prefs);
  
  runApp(MyApp(
    foodRepository: foodRepository,
    isDarkMode: isDarkMode,
  ));
}

final ThemeData lightTheme = ThemeData(
  primaryColor: Color(0xFFB39DDB), // Pastel Purple
  scaffoldBackgroundColor: Color(0xFFF8F8F8), // Light Pastel Gray
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFFB39DDB),
    foregroundColor: Colors.white,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFFB39DDB),
      foregroundColor: Colors.white,
    ),
  ),
  textTheme: TextTheme(
    bodyLarge: TextStyle(color: Color(0xFF424242)),
    bodyMedium: TextStyle(color: Color(0xFF616161)),
  ),
  cardColor: Color(0xFFFFFFFF),
);

final ThemeData darkTheme = ThemeData.dark().copyWith(
  primaryColor: Color(0xFF9575CD), // Darker Pastel Purple
  scaffoldBackgroundColor: Color(0xFF121212),
  appBarTheme: AppBarTheme(
    backgroundColor: Color(0xFF9575CD),
    foregroundColor: Colors.white,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF9575CD),
      foregroundColor: Colors.white,
    ),
  ),
  cardColor: Color(0xFF1E1E1E),
);

class MyApp extends StatelessWidget {
  final domain.FoodRepository foodRepository;
  final bool isDarkMode;
  
  const MyApp({super.key, 
    required this.foodRepository,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FoodLogCubit(foodRepository)..loadDailyLog(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AI Scan Calorie',
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
        home: MainScreen(),
        routes: {
          '/main': (context) => MainScreen(),
          '/home': (context) => HomeScreen(), 
          '/settings': (context) => SettingsScreen(),
        },
      ),
    );
  }
}