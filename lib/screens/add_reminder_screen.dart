import 'package:flutter/material.dart';
import '../models/reminder_model.dart';
import '../services/auth_service.dart';
import '../services/reminder_service.dart';
import '../utils/constants.dart';

class AddReminderScreen extends StatefulWidget {
  const AddReminderScreen({Key? key}) : super(key: key);

  @override
  State<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends State<AddReminderScreen> {
  final authService = AuthService();
  final reminderService = ReminderService();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final diseaseController = TextEditingController();

  ReminderType selectedType = ReminderType.custom;
  TimeOfDay selectedTime = TimeOfDay.now();
  List<int> selectedDays = [];
  bool pauseDuringMeals = false;
  DateTime? selectedCustomDate;
  int? waterInterval = 20;

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    diseaseController.dispose();
    super.dispose();
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedCustomDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        selectedCustomDate = picked;
      });
    }
  }

  void _saveReminder() async {
    if (titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a reminder title')),
      );
      return;
    }

    if (selectedDays.isEmpty && selectedCustomDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please select at least one day or a custom date')),
      );
      return;
    }

    final reminder = Reminder(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: authService.currentUser!.id,
      title: titleController.text,
      description: descriptionController.text.isEmpty ? null : descriptionController.text,
      type: selectedType,
      hour: selectedTime.hour,
      minute: selectedTime.minute,
      daysOfWeek: selectedDays,
      enabled: true,
      medicineDisease: selectedType == ReminderType.medicine && diseaseController.text.isNotEmpty
          ? diseaseController.text
          : null,
      waterIntervalMinutes: selectedType == ReminderType.water ? waterInterval : null,
      customDate: selectedCustomDate,
      pauseDuringMeals: pauseDuringMeals,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    try {
      await reminderService.addReminder(reminder);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Reminder added successfully!')),
        );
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Reminder'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Reminder Type
            Text('Reminder Type',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: ReminderType.values.length,
              itemBuilder: (context, index) {
                final type = ReminderType.values[index];
                final typeStr = type.toString().split('.').last;
                final emoji = AppConstants.reminderTypeEmojis[typeStr] ?? '⏰';
                final isSelected = selectedType == type;

                return GestureDetector(
                  onTap: () => setState(() => selectedType = type),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.primaryColor : Colors.white,
                      border: Border.all(
                        color: isSelected ? AppTheme.primaryColor : AppTheme.lightTextColor,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(emoji, style: const TextStyle(fontSize: 32)),
                        const SizedBox(height: 8),
                        Text(
                          AppConstants.reminderTypeNames[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppTheme.textColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            // Title
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Reminder Title',
                prefixIcon: Icon(Icons.title),
              ),
            ),
            const SizedBox(height: 16),
            // Description
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (Optional)',
                prefixIcon: Icon(Icons.description),
              ),
            ),
            const SizedBox(height: 16),
            // Disease (for medicine)
            if (selectedType == ReminderType.medicine) ...[
              TextField(
                controller: diseaseController,
                decoration: const InputDecoration(
                  labelText: 'Disease/Condition',
                  prefixIcon: Icon(Icons.medical_information),
                ),
              ),
              const SizedBox(height: 16),
            ],
            // Water interval (for water)
            if (selectedType == ReminderType.water) ...[
              Text('Reminder Interval (minutes)',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              DropdownButton<int>(
                isExpanded: true,
                value: waterInterval,
                items: [15, 20, 30, 45, 60].map((int value) {
                  return DropdownMenuItem<int>(
                    value: value,
                    child: Text('$value minutes'),
                  );
                }).toList(),
                onChanged: (int? value) {
                  if (value != null) {
                    setState(() => waterInterval = value);
                  }
                },
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: const Text('Pause during meal times'),
                value: pauseDuringMeals,
                onChanged: (value) => setState(() => pauseDuringMeals = value ?? false),
              ),
              const SizedBox(height: 16),
            ],
            // Time
            ListTile(
              title: const Text('Time'),
              trailing: Text(
                selectedTime.format(context),
                style: const TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              onTap: _selectTime,
              contentPadding: EdgeInsets.zero,
            ),
            const Divider(),
            const SizedBox(height: 16),
            // Days selection (for recurring) or date picker (for one-time)
            if (selectedType != ReminderType.alcohol) ...[
              Text('Repeat On',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: List<Widget>.generate(7, (int index) {
                  final dayName = AppConstants.daysOfWeek[index];
                  final isSelected = selectedDays.contains(index);

                  return FilterChip(
                    label: Text(dayName.substring(0, 3)),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          selectedDays.add(index);
                        } else {
                          selectedDays.remove(index);
                        }
                      });
                    },
                  );
                }),
              ),
            ] else ...[
              Text('Date',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ListTile(
                title: const Text('Select Date'),
                trailing: Text(
                  selectedCustomDate != null
                      ? '${selectedCustomDate!.day}/${selectedCustomDate!.month}/${selectedCustomDate!.year}'
                      : 'Not selected',
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: _selectDate,
                contentPadding: EdgeInsets.zero,
              ),
            ],
            const SizedBox(height: 32),
            // Save button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveReminder,
                child: const Text('Save Reminder'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
