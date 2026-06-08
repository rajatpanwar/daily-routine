import 'package:flutter/material.dart';
import 'models/reminder_model.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'screens/add_reminder_screen.dart';
import 'screens/reminder_detail_screen.dart';
import 'services/auth_service.dart';
import 'utils/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load current user
  final authService = AuthService();
  await authService.loadCurrentUser();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: authService.isLoggedIn() ? const HomeScreen() : const AuthScreen(),
      routes: {
        '/auth': (_) => const AuthScreen(),
        '/home': (_) => const HomeScreen(),
        '/add-reminder': (_) => const AddReminderScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/reminder-detail') {
          final reminder = settings.arguments as Reminder;
          return MaterialPageRoute(
            builder: (_) => ReminderDetailScreen(reminder: reminder),
          );
        }
        return null;
      },
    );
  }
}
