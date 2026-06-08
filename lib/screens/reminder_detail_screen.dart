import 'package:flutter/material.dart';
import '../models/reminder_model.dart';
import '../services/reminder_service.dart';
import '../utils/constants.dart';

class ReminderDetailScreen extends StatefulWidget {
  final Reminder reminder;

  const ReminderDetailScreen({Key? key, required this.reminder})
      : super(key: key);

  @override
  State<ReminderDetailScreen> createState() => _ReminderDetailScreenState();
}

class _ReminderDetailScreenState extends State<ReminderDetailScreen> {
  final reminderService = ReminderService();
  late Reminder reminder;

  @override
  void initState() {
    super.initState();
    reminder = widget.reminder;
  }

  void _deleteReminder() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Reminder?'),
        content: const Text('Are you sure you want to delete this reminder?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: AppTheme.dangerColor)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await reminderService.deleteReminder(reminder.id);
        if (mounted) {
          Navigator.pop(context, true);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final typeStr = reminder.type.toString().split('.').last;
    final emoji = AppConstants.reminderTypeEmojis[typeStr] ?? '⏰';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminder Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _deleteReminder,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 64)),
                  const SizedBox(height: 16),
                  Text(
                    reminder.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Details card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('Type', AppConstants.reminderTypeNames[reminder.type.index]),
                    const Divider(),
                    _buildDetailRow('Time', reminder.timeString),
                    const Divider(),
                    _buildDetailRow(
                      'Frequency',
                      reminder.customDate != null
                          ? 'One-time: ${reminder.customDate!.day}/${reminder.customDate!.month}/${reminder.customDate!.year}'
                          : reminder.daysOfWeek.map((d) => AppConstants.daysOfWeek[d]).join(', '),
                    ),
                    if (reminder.description != null) ...[
                      const Divider(),
                      _buildDetailRow('Description', reminder.description!),
                    ],
                    if (reminder.medicineDisease != null) ...[
                      const Divider(),
                      _buildDetailRow('Disease/Condition', reminder.medicineDisease!),
                    ],
                    if (reminder.waterIntervalMinutes != null) ...[
                      const Divider(),
                      _buildDetailRow('Interval', '${reminder.waterIntervalMinutes} minutes'),
                    ],
                    if (reminder.pauseDuringMeals) ...[
                      const Divider(),
                      _buildDetailRow('Pause During Meals', reminder.pauseDuringMeals ? 'Yes' : 'No'),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Status
            Container(
              decoration: BoxDecoration(
                color: reminder.enabled
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEE2E2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: reminder.enabled
                      ? AppTheme.secondaryColor
                      : AppTheme.dangerColor,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    reminder.enabled ? Icons.check_circle : Icons.cancel,
                    color: reminder.enabled
                        ? AppTheme.secondaryColor
                        : AppTheme.dangerColor,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    reminder.enabled ? 'Reminder is Active' : 'Reminder is Inactive',
                    style: TextStyle(
                      color: reminder.enabled
                          ? AppTheme.secondaryColor
                          : AppTheme.dangerColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppTheme.lightTextColor,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: AppTheme.textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
