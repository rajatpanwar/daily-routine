import 'package:flutter/material.dart';
import '../models/reminder_model.dart';
import '../services/auth_service.dart';
import '../services/reminder_service.dart';
import '../utils/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final authService = AuthService();
  final reminderService = ReminderService();
  late List<Reminder> todayReminders = [];

  @override
  void initState() {
    super.initState();
    _loadTodayReminders();
  }

  void _loadTodayReminders() async {
    if (authService.currentUser != null) {
      final reminders = await reminderService.getTodayReminders(authService.currentUser!.id);
      setState(() {
        todayReminders = reminders;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = authService.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: Text('Hi, ${user?.name}! 👋'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.logout();
              if (mounted) {
                Navigator.pushReplacementNamed(context, '/auth');
              }
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _loadTodayReminders();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date and status card
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today\'s Schedule',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You have ${todayReminders.length} reminders today',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white70,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Today's reminders
              Text(
                'Upcoming Reminders',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 12),
              if (todayReminders.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        const Icon(Icons.checklist_outlined, size: 64, color: AppTheme.lightTextColor),
                        const SizedBox(height: 16),
                        Text(
                          'No reminders for today',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppTheme.lightTextColor,
                              ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: todayReminders.length,
                  itemBuilder: (context, index) {
                    final reminder = todayReminders[index];
                    final emoji = AppConstants.reminderTypeEmojis[
                        reminder.type.toString().split('.').last] ??
                        '⏰';

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: Text(emoji, style: const TextStyle(fontSize: 24)),
                        title: Text(reminder.title),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text(
                              reminder.timeString,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            if (reminder.medicineDisease != null)
                              Text(
                                'For: ${reminder.medicineDisease}',
                                style: const TextStyle(fontSize: 12),
                              ),
                            if (reminder.description != null)
                              Text(
                                reminder.description!,
                                style: const TextStyle(fontSize: 12),
                              ),
                          ],
                        ),
                        trailing: Switch(
                          value: reminder.enabled,
                          onChanged: (value) async {
                            final updated = Reminder(
                              id: reminder.id,
                              userId: reminder.userId,
                              title: reminder.title,
                              description: reminder.description,
                              type: reminder.type,
                              hour: reminder.hour,
                              minute: reminder.minute,
                              daysOfWeek: reminder.daysOfWeek,
                              enabled: value,
                              medicineDisease: reminder.medicineDisease,
                              waterIntervalMinutes: reminder.waterIntervalMinutes,
                              customDate: reminder.customDate,
                              pauseDuringMeals: reminder.pauseDuringMeals,
                              createdAt: reminder.createdAt,
                              updatedAt: DateTime.now(),
                            );
                            await reminderService.updateReminder(updated);
                            _loadTodayReminders();
                          },
                        ),
                        onTap: () {
                          Navigator.pushNamed(context, '/reminder-detail',
                              arguments: reminder);
                        },
                      ),
                    );
                  },
                ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.pushNamed(context, '/add-reminder');
          if (result == true) {
            _loadTodayReminders();
          }
        },
        tooltip: 'Add Reminder',
        child: const Icon(Icons.add),
      ),
    );
  }
}
