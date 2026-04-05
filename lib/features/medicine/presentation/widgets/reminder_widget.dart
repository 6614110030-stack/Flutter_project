import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medpocket/features/medicine/domain/entities/reminder.dart';
import 'package:medpocket/features/medicine/presentation/cubit/language_cubit.dart';

const _kGreen900 = Color(0xFF0D6E4E);
const _kGreen700 = Color(0xFF1A8B63);

class ReminderWidget extends StatefulWidget {
  final Reminder? reminder;
  final String medicineName;
  final ValueChanged<Reminder> onReminderChanged;

  const ReminderWidget({
    Key? key,
    this.reminder,
    required this.medicineName,
    required this.onReminderChanged,
  }) : super(key: key);

  @override
  State<ReminderWidget> createState() => _ReminderWidgetState();
}

class _ReminderWidgetState extends State<ReminderWidget> {
  late TimeOfDay _selectedTime;
  late List<int> _selectedDays;
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    if (widget.reminder != null) {
      final time = widget.reminder!.time.split(':');
      _selectedTime =
          TimeOfDay(hour: int.parse(time[0]), minute: int.parse(time[1]));
      _selectedDays = List.from(widget.reminder!.daysOfWeek);
      _notesController = TextEditingController(text: widget.reminder!.notes);
    } else {
      _selectedTime = const TimeOfDay(hour: 8, minute: 0);
      _selectedDays = [0, 1, 2, 3, 4]; // Monday to Friday by default
      _notesController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _timePickerDialog(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
        _updateReminder();
      });
    }
  }

  void _toggleDay(int day) {
    setState(() {
      if (_selectedDays.contains(day)) {
        _selectedDays.remove(day);
      } else {
        _selectedDays.add(day);
        _selectedDays.sort();
      }
      _updateReminder();
    });
  }

  void _updateReminder() {
    final reminder = (widget.reminder ?? Reminder(
      id: 0,
      medicineId: 0,
      medicineName: widget.medicineName,
      time: '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
      daysOfWeek: _selectedDays,
      isActive: true,
      notes: _notesController.text,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    )).copyWith(
      time: '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
      daysOfWeek: _selectedDays,
      notes: _notesController.text,
      updatedAt: DateTime.now(),
    );
    widget.onReminderChanged(reminder);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCubit = context.read<LanguageCubit>();
    
    // Get localized day labels (Monday to Sunday)
    final days = [
      languageCubit.getString('day_monday'),
      languageCubit.getString('day_tuesday'),
      languageCubit.getString('day_wednesday'),
      languageCubit.getString('day_thursday'),
      languageCubit.getString('day_friday'),
      languageCubit.getString('day_saturday'),
      languageCubit.getString('day_sunday'),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C2B23) : const Color(0xFFF8FAF9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? Colors.white12 : const Color(0xFFE5EDE9),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            languageCubit.getString('set_reminder_time'),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF0F1A15),
            ),
          ),
          const SizedBox(height: 12),
          // Time picker
          GestureDetector(
            onTap: () => _timePickerDialog(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF0F1A15) : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _kGreen700,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.access_time, color: _kGreen900, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: _kGreen700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Day selector
          Text(
            'วันในสัปดาห์',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white70 : const Color(0xFF6B7C74),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: List.generate(7, (i) {
              final isSelected = _selectedDays.contains(i);
              return GestureDetector(
                onTap: () => _toggleDay(i),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? _kGreen900
                        : (isDark ? const Color(0xFF0F1A15) : Colors.white),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected
                          ? _kGreen700
                          : (isDark ? Colors.white12 : const Color(0xFFE5EDE9)),
                      width: 1.5,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      days[i],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : Colors.grey,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          // Notes
          TextField(
            controller: _notesController,
            onChanged: (_) => _updateReminder(),
            maxLines: 2,
            style: TextStyle(
              color: isDark ? Colors.white : const Color(0xFF0F1A15),
              fontSize: 12,
            ),
            decoration: InputDecoration(
              hintText: 'หมายเหตุเพิ่มเติม (ตัวเลือก)',
              hintStyle: TextStyle(
                color: isDark ? Colors.white38 : const Color(0xFFAAB3AD),
              ),
              filled: true,
              fillColor: isDark ? const Color(0xFF0F1A15) : Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: isDark ? Colors.white12 : const Color(0xFFE5EDE9),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: isDark ? Colors.white12 : const Color(0xFFE5EDE9),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: _kGreen700, width: 2),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
