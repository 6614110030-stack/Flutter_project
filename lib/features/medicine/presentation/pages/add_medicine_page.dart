import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:medpocket/injection_container.dart';
import 'package:medpocket/core/services/notification_service.dart';
import '../bloc/medicine_bloc.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/entities/reminder.dart';
import '../cubit/language_cubit.dart';
import '../cubit/settings_cubit.dart';
import '../widgets/reminder_widget.dart';

const _kGreen900 = Color(0xFF0D6E4E);
const _kGreen700 = Color(0xFF1A8B63);

@RoutePage()
class AddMedicinePage extends StatefulWidget {
  const AddMedicinePage({super.key});

  @override
  State<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends State<AddMedicinePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _dosageCtrl = TextEditingController();
  final _instructionsCtrl = TextEditingController();
  String _selectedCategoryKey = 'pain_reliever';
  bool _isSaving = false;
  Reminder? _selectedReminder;

  final _categoryKeys = [
    ('pain_reliever',   Icons.medication_rounded,    Color(0xFFE65100)),
    ('antibiotic', Icons.biotech_rounded,        Color(0xFF0D47A1)),
    ('vitamin',    Icons.star_rounded,            Color(0xFF1B5E20)),
    ('acid_reducer',   Icons.science_rounded,          Color(0xFF4A148C)),
    ('other',      Icons.more_horiz_rounded,       Color(0xFF37474F)),
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _dosageCtrl.dispose();
    _instructionsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCubit = context.read<LanguageCubit>();

    return BlocListener<MedicineBloc, MedicineState>(
      listener: (context, state) {
        if (_isSaving && state is MedicineLoaded) {
          setState(() => _isSaving = false);
          
          // Schedule notification if reminder was set
          if (_selectedReminder != null && state.medicines.isNotEmpty) {
            final lastMedicine = state.medicines.last;
            final soundEnabled = context.read<SettingsCubit>().state.notificationSound;
            sl<NotificationService>().scheduleNotification(
              id: lastMedicine.id,
              title: lastMedicine.name,
              body: '⏰ ${languageCubit.getString('medicine_reminder')}: ${lastMedicine.dosage}',
              time: _selectedReminder!.time,
              daysOfWeek: _selectedReminder!.daysOfWeek,
              enableSound: soundEnabled,
            );
          }
          
          // Close page immediately after successful add
          Navigator.pop(context);
          // Show success feedback
          Future.delayed(const Duration(milliseconds: 100), () {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.check_circle_rounded,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text(languageCubit.getString('medicine_added_success'),
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  backgroundColor: _kGreen900,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsets.all(16),
                  duration: const Duration(milliseconds: 1500),
                ),
              );
            }
          });
        }
        if (_isSaving && state is MedicineError) {
          setState(() => _isSaving = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(languageCubit.getString('error'),
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              backgroundColor: const Color(0xFFD32F2F),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0F1A15) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? Colors.white24 : Colors.black12,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 20,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                languageCubit.getString('add_new_medicine'),
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: isDark ? Colors.white : const Color(0xFF0F1A15),
                                ),
                              ),
                              Text(
                                languageCubit.getString('fill_complete_info'),
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isDark ? Colors.white54 : const Color(0xFF6B7C74),
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: Icon(
                              Icons.close_rounded,
                              color: isDark ? Colors.white54 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Category selector
                      _Label(text: languageCubit.getString('medicine_category'), isDark: isDark),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 72,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _categoryKeys.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 10),
                          itemBuilder: (_, i) {
                            final catKey = _categoryKeys[i];
                            final sel = catKey.$1 == _selectedCategoryKey;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedCategoryKey = catKey.$1),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                width: 70,
                                decoration: BoxDecoration(
                                  color: sel
                                      ? catKey.$3.withOpacity(isDark ? 0.25 : 0.1)
                                      : (isDark ? const Color(0xFF1C2B23) : const Color(0xFFF8FAF9)),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: sel ? catKey.$3 : Colors.transparent,
                                    width: 1.5,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(catKey.$2,
                                        color: sel ? catKey.$3 : (isDark ? Colors.white38 : Colors.black38),
                                        size: 22),
                                    const SizedBox(height: 4),
                                    Text(
                                      languageCubit.getString('category_${catKey.$1}'),
                                      style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        color: sel ? catKey.$3 : (isDark ? Colors.white54 : Colors.black54),
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      _Label(text: '${languageCubit.getString('medicine_name')} *', isDark: isDark),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameCtrl,
                        keyboardType: TextInputType.text,
                        style: TextStyle(
                          color: isDark ? Colors.white : const Color(0xFF0F1A15),
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: _inputDeco(languageCubit.getString('medicine_name_hint'), isDark,
                            icon: Icons.medication_rounded),
                        validator: (v) =>
                            (v?.isEmpty ?? true) ? languageCubit.getString('please_enter_name') : null,
                      ),
                      const SizedBox(height: 16),

                      _Label(text: '${languageCubit.getString('medicine_dosage')} *', isDark: isDark),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _dosageCtrl,
                        keyboardType: TextInputType.text,
                        style: TextStyle(
                          color: isDark ? Colors.white : const Color(0xFF0F1A15),
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: _inputDeco(languageCubit.getString('medicine_dosage_hint'), isDark,
                            icon: Icons.schedule_rounded),
                        validator: (v) =>
                            (v?.isEmpty ?? true) ? languageCubit.getString('please_enter_dosage') : null,
                      ),
                      const SizedBox(height: 16),

                      _Label(text: languageCubit.getString('instructions'), isDark: isDark),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _instructionsCtrl,
                        keyboardType: TextInputType.multiline,
                        maxLines: 3,
                        style: TextStyle(
                          color: isDark ? Colors.white : const Color(0xFF0F1A15),
                        ),
                        decoration: _inputDeco(
                            languageCubit.getString('instructions_hint'), isDark),
                      ),
                      const SizedBox(height: 28),

                      // Reminder Widget
                      ReminderWidget(
                        medicineName: _nameCtrl.text.isNotEmpty
                            ? _nameCtrl.text
                            : 'ยา',
                        onReminderChanged: (reminder) {
                          setState(() => _selectedReminder = reminder);
                        },
                      ),
                      const SizedBox(height: 28),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton(
                          onPressed: _isSaving ? null : _save,
                          style: FilledButton.styleFrom(
                            backgroundColor: _kGreen900,
                            disabledBackgroundColor: _kGreen900.withOpacity(0.5),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          child: _isSaving
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : Text(
                                  languageCubit.getString('save_medicine'),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDeco(String hint, bool isDark, {IconData? icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: isDark ? Colors.white30 : const Color(0xFFB0BDB7),
        fontSize: 13,
      ),
      prefixIcon: icon != null
          ? Icon(icon, color: isDark ? Colors.white30 : const Color(0xFF6B7C74), size: 20)
          : null,
      filled: true,
      fillColor: isDark ? const Color(0xFF1C2B23) : const Color(0xFFF8FAF9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
            color: isDark ? Colors.white12 : const Color(0xFFE5EDE9)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
            color: isDark ? Colors.white12 : const Color(0xFFE5EDE9)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _kGreen700, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  String _getCategoryValue(String key) {
    switch (key) {
      case 'pain_reliever': return 'ยาแก้ปวด';
      case 'antibiotic': return 'ยาปฏิชีวนะ';
      case 'vitamin': return 'วิตามิน';
      case 'acid_reducer': return 'ยาลดกรด';
      case 'other': return 'อื่นๆ';
      default: return 'อื่นๆ';
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isSaving = true);
      context.read<MedicineBloc>().add(
            AddMedicine(Medicine(
              id: 0,
              name: _nameCtrl.text.trim(),
              dosage: _dosageCtrl.text.trim(),
              instructions: _instructionsCtrl.text.trim(),
              category: _getCategoryValue(_selectedCategoryKey),
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            )),
          );
    }
  }
}

class _Label extends StatelessWidget {
  const _Label({required this.text, required this.isDark});
  final String text;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 13,
        color: isDark ? Colors.white70 : const Color(0xFF0F1A15),
      ),
    );
  }
}