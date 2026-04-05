import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

class EditMedicinePage extends StatefulWidget {
  final Medicine medicine;

  const EditMedicinePage({super.key, required this.medicine});

  @override
  State<EditMedicinePage> createState() => _EditMedicinePageState();

  static Future<void> show(BuildContext context, Medicine medicine) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: context.read<MedicineBloc>(),
        child: DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          snap: true,
          snapSizes: const [0.5, 0.7, 0.95],
          builder: (context, scrollController) => Material(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              child: SingleChildScrollView(
                controller: scrollController,
                child: EditMedicinePage(medicine: medicine),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  final bool isDark;

  const _Label({required this.text, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 14,
        color: isDark ? Colors.white : const Color(0xFF0F1A15),
      ),
    );
  }
}

class _EditMedicinePageState extends State<EditMedicinePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _dosageCtrl;
  late final TextEditingController _instructionsCtrl;
  String _selectedCategoryKey = '';
  Reminder? _selectedReminder;

  final _categoryKeys = ['pain_reliever', 'antibiotic', 'vitamin', 'acid_reducer', 'other'];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.medicine.name);
    _dosageCtrl = TextEditingController(text: widget.medicine.dosage);
    _instructionsCtrl = TextEditingController(text: widget.medicine.instructions);
    // _selectedCategoryKey will be set in build() where we have context
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _dosageCtrl.dispose();
    _instructionsCtrl.dispose();
    super.dispose();
  }

  String _getCategoryKey(String value, LanguageCubit lang) {
    switch (value) {
      case 'ยาแก้ปวด':
      case 'Pain reliever':
        return 'pain_reliever';
      case 'ยาปฏิชีวนะ':
      case 'Antibiotic':
        return 'antibiotic';
      case 'วิตามิน':
      case 'Vitamin':
        return 'vitamin';
      case 'ยาลดกรด':
      case 'Acid reducer':
        return 'acid_reducer';
      default:
        return 'other';
    }
  }

  String _getCategoryValue(String key, LanguageCubit lang) {
    Map<String, String> catMap = {
      'pain_reliever': lang.getString('category_pain_reliever'),
      'antibiotic': lang.getString('category_antibiotic'),
      'vitamin': lang.getString('category_vitamin'),
      'acid_reducer': lang.getString('category_acid_reducer'),
      'other': lang.getString('category_other'),
    };
    return catMap[key] ?? catMap['other']!;
  }

  void _handleSave() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final languageCubit = context.read<LanguageCubit>();
    context.read<MedicineBloc>().add(
          EditMedicine(
            id: widget.medicine.id,
            name: _nameCtrl.text.trim(),
            dosage: _dosageCtrl.text.trim(),
            category: _getCategoryValue(_selectedCategoryKey, languageCubit),
            instructions: _instructionsCtrl.text.trim(),
          ),
        );
    
    // Reschedule notification if reminder was changed
    if (_selectedReminder != null) {
      final soundEnabled = context.read<SettingsCubit>().state.notificationSound;
      // Cancel old notification first
      sl<NotificationService>().cancelNotification(widget.medicine.id);
      // Schedule new notification
      sl<NotificationService>().scheduleNotification(
        id: widget.medicine.id,
        title: _nameCtrl.text.trim(),
        body: '⏰ ${languageCubit.getString('medicine_reminder')}: ${_dosageCtrl.text.trim()}',
        time: _selectedReminder!.time,
        daysOfWeek: _selectedReminder!.daysOfWeek,
        enableSound: soundEnabled,
      );
    }
  }

  InputDecoration _inputDeco(String hint, bool isDark, {IconData? icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: isDark ? Colors.white38 : const Color(0xFFAAB3AD)),
      prefixIcon: icon != null ? Icon(icon, color: _kGreen900, size: 20) : null,
      filled: true,
      fillColor: isDark ? const Color(0xFF1C2B23) : Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: isDark ? Colors.white12 : const Color(0xFFE5EDE9)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: isDark ? Colors.white12 : const Color(0xFFE5EDE9)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _kGreen700, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCubit = context.read<LanguageCubit>();
    
    // Initialize category key on first build
    if (_selectedCategoryKey.isEmpty) {
      _selectedCategoryKey = _getCategoryKey(widget.medicine.category, languageCubit);
    }

    return BlocListener<MedicineBloc, MedicineState>(
      listener: (context, state) {
        if (state is MedicineLoaded) {
          setState(() => _isLoading = false);
          // Close page immediately after successful save
          Navigator.pop(context);
          // Show quick success feedback
          Future.delayed(const Duration(milliseconds: 100), () {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(languageCubit.getString('changes_saved'),
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  backgroundColor: _kGreen900,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsets.all(16),
                  duration: const Duration(milliseconds: 1500),
                ),
              );
            }
          });
        }
        if (state is MedicineError) {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(languageCubit.getString('error'),
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              backgroundColor: const Color(0xFFD32F2F),
            ),
          );
        }
      },
      child: SingleChildScrollView(
        child: Container(
          color: isDark ? const Color(0xFF0F1A15) : const Color(0xFFF8FAF9),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 16),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white24 : Colors.black12,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  languageCubit.getString('edit_medicine'),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF0F1A15),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Label(text: ' *', isDark: isDark),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameCtrl,
                        keyboardType: TextInputType.text,
                        style: TextStyle(
                          color: isDark ? Colors.white : const Color(0xFF0F1A15),
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: _inputDeco(languageCubit.getString('medicine_name_hint'), isDark, icon: Icons.medication_rounded),
                        validator: (v) => (v?.isEmpty ?? true) ? languageCubit.getString('please_enter_name') : null,
                      ),
                      const SizedBox(height: 16),
                      _Label(text: ' *', isDark: isDark),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _dosageCtrl,
                        keyboardType: TextInputType.text,
                        style: TextStyle(
                          color: isDark ? Colors.white : const Color(0xFF0F1A15),
                          fontWeight: FontWeight.w500,
                        ),
                        decoration: _inputDeco(languageCubit.getString('medicine_dosage_hint'), isDark, icon: Icons.schedule_rounded),
                        validator: (v) => (v?.isEmpty ?? true) ? languageCubit.getString('please_enter_dosage') : null,
                      ),
                      const SizedBox(height: 16),
                      _Label(text: '${languageCubit.getString('category')} *', isDark: isDark),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: _selectedCategoryKey,
                        items: _categoryKeys.map((key) => DropdownMenuItem(value: key, child: Text(languageCubit.getString('category_$key')))).toList(),
                        onChanged: (val) => setState(() => _selectedCategoryKey = val!),
                        decoration: _inputDeco(languageCubit.getString('category_hint'), isDark, icon: Icons.category_rounded),
                        style: TextStyle(color: isDark ? Colors.white : const Color(0xFF0F1A15)),
                        dropdownColor: isDark ? const Color(0xFF1C2B23) : Colors.white,
                      ),
                      const SizedBox(height: 16),
                      _Label(text: languageCubit.getString('instructions'), isDark: isDark),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _instructionsCtrl,
                        keyboardType: TextInputType.multiline,
                        maxLines: 3,
                        style: TextStyle(color: isDark ? Colors.white : const Color(0xFF0F1A15)),
                        decoration: _inputDeco(languageCubit.getString('instructions_hint'), isDark),
                      ),
                      const SizedBox(height: 24),
                      // Reminder Widget
                      ReminderWidget(
                        reminder: _selectedReminder,
                        medicineName: _nameCtrl.text,
                        onReminderChanged: (reminder) {
                          setState(() {
                            _selectedReminder = reminder;
                          });
                        },
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _handleSave,
                    style: FilledButton.styleFrom(
                      backgroundColor: _kGreen900,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)),
                          )
                        : Text(
                            languageCubit.getString('save_changes'),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
