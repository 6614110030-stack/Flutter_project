import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/medicine.dart';
import '../../presentation/bloc/medicine_bloc.dart';
import '../../presentation/cubit/language_cubit.dart';
import 'package:medpocket/injection_container.dart';
import '../../data/datasources/ai_remote_datasource.dart';
import '../../data/models/ai_summary_dto.dart';
import 'edit_medicine_page.dart';

const _kGreen900 = Color(0xFF0D6E4E);
const _kGreen700 = Color(0xFF1A8B63);
const _kGreen100 = Color(0xFFE6F4EE);

@RoutePage()
class MedicineDetailPage extends StatefulWidget {
  final Medicine medicine;
  const MedicineDetailPage({super.key, required this.medicine});

  @override
  State<MedicineDetailPage> createState() => _MedicineDetailPageState();
}

class _MedicineDetailPageState extends State<MedicineDetailPage> {
  AiSummaryDto? _aiSummary;
  bool _isLoadingAi = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchAiAnalysis();
  }

  Future<void> _fetchAiAnalysis() async {
    setState(() { _isLoadingAi = true; _error = null; });
    try {
      final result = await sl<AiRemoteDataSource>().fetchAiSummary(
        name: widget.medicine.name,
        dosage: widget.medicine.dosage,
        instructions: widget.medicine.instructions,
      );
      setState(() { _aiSummary = result; _isLoadingAi = false; });
    } catch (e) {
      setState(() {
        final lang = context.read<LanguageCubit>();
        _error = lang.getString('ai_cannot_load');
        _isLoadingAi = false;
      });
    }
  }

  void _showDeleteDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCubit = context.read<LanguageCubit>();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1C2B23) : Colors.white,
        title: Text(
          languageCubit.getString('delete_medicine'),
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF0F1A15),
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          '${languageCubit.getString('delete_confirmation')} "${widget.medicine.name}"?',
          style: TextStyle(
            color: isDark ? Colors.white70 : const Color(0xFF2D4037),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              languageCubit.getString('cancel'),
              style: TextStyle(color: isDark ? Colors.white54 : Colors.black54),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              context.read<MedicineBloc>().add(DeleteMedicine(widget.medicine.id));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.check_circle_rounded,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 8),
                      Text(languageCubit.getString('medicine_deleted'),
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                    ],
                  ),
                  backgroundColor: _kGreen900,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsets.all(16),
                ),
              );
            },
            child: const Text(
              'ลบ',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  static const _catIcons = {
    'ยาแก้ปวด':    Icons.medication_rounded,
    'ยาปฏิชีวนะ':  Icons.biotech_rounded,
    'วิตามิน':      Icons.star_rounded,
    'ยาลดกรด':     Icons.science_rounded,
  };
  static const _catColors = {
    'ยาแก้ปวด':    Color(0xFFE65100),
    'ยาปฏิชีวนะ':  Color(0xFF0D47A1),
    'วิตามิน':      Color(0xFF1B5E20),
    'ยาลดกรด':     Color(0xFF4A148C),
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final med = widget.medicine;
    final cat = med.category;
    final icon = _catIcons[cat] ?? Icons.medication_outlined;
    final iconColor = _catColors[cat] ?? _kGreen900;
    final dateStr = DateFormat('d MMM yyyy').format(med.createdAt);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1A15) : Colors.white,
      body: CustomScrollView(
        slivers: [
          // Hero header
          SliverAppBar(
            pinned: true,
            expandedHeight: 180,
            backgroundColor: isDark ? const Color(0xFF0F1A15) : Colors.white,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back_rounded,
                    size: 18,
                    color: isDark ? Colors.white : Colors.black87),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: _kGreen900.withOpacity(isDark ? 0.2 : 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.edit_rounded,
                      size: 18,
                      color: _kGreen900),
                ),
                onPressed: () => EditMedicinePage.show(context, widget.medicine),
              ),
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(isDark ? 0.2 : 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.delete_outline_rounded,
                      size: 18,
                      color: Colors.red),
                ),
                onPressed: () => _showDeleteDialog(context),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? iconColor.withOpacity(0.15)
                      : iconColor.withOpacity(0.08),
                ),
                child: Center(
                  child: Icon(icon, size: 80, color: iconColor.withOpacity(0.6)),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Category badge + name
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: iconColor.withOpacity(isDark ? 0.2 : 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          color: iconColor,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  med.name,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF0F1A15),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'อัปเดต: $dateStr',
                  style: TextStyle(
                    color: isDark ? Colors.white38 : const Color(0xFF6B7C74),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 24),

                // Info cards
                _InfoSection(isDark: isDark, medicine: med),
                const SizedBox(height: 24),

                // AI Section
                _AiSection(
                  isDark: isDark,
                  isLoading: _isLoadingAi,
                  error: _error,
                  summary: _aiSummary,
                  onRetry: _fetchAiAnalysis,
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.isDark, required this.medicine});
  final bool isDark;
  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final rows = [
      (Icons.medication_liquid_rounded, 'ขนาดยา', medicine.dosage),
      (Icons.format_list_bulleted_rounded, 'วิธีใช้', medicine.instructions),
      (Icons.category_rounded, 'หมวดหมู่', medicine.category),
    ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C2B23) : const Color(0xFFF8FAF9),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: isDark ? Colors.white10 : const Color(0xFFE5EDE9)),
      ),
      child: Column(
        children: rows.asMap().entries.map((e) {
          final i = e.key;
          final r = e.value;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white10 : _kGreen100,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(r.$1, size: 18, color: _kGreen700),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r.$2,
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? Colors.white38 : const Color(0xFF6B7C74),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            r.$3.isEmpty ? '-' : r.$3,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : const Color(0xFF0F1A15),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (i < rows.length - 1)
                Divider(
                  height: 1,
                  color: isDark ? Colors.white10 : const Color(0xFFE5EDE9),
                  indent: 16,
                  endIndent: 16,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _AiSection extends StatelessWidget {
  const _AiSection({
    required this.isDark,
    required this.isLoading,
    required this.error,
    required this.summary,
    required this.onRetry,
  });

  final bool isDark, isLoading;
  final String? error;
  final AiSummaryDto? summary;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF0D3026), const Color(0xFF0A1F18)]
              : [const Color(0xFFF2FAF6), const Color(0xFFE6F4EE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: isDark ? _kGreen900.withOpacity(0.4) : _kGreen100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _kGreen900,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.white, size: 13),
                    SizedBox(width: 5),
                    Text('Gemini AI',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              const Spacer(),
              if (!isLoading && (error != null || summary == null))
                GestureDetector(
                  onTap: onRetry,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white10 : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.refresh_rounded,
                            size: 13,
                            color: isDark ? Colors.white54 : _kGreen700),
                        const SizedBox(width: 4),
                        Text('โหลดใหม่',
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? Colors.white54 : _kGreen700,
                              fontWeight: FontWeight.w600,
                            )),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          if (isLoading)
            Column(
              children: [
                const LinearProgressIndicator(
                  backgroundColor: Colors.transparent,
                  color: _kGreen700,
                ),
                const SizedBox(height: 10),
                Text(
                  'กำลังวิเคราะห์ข้อมูลยา...',
                  style: TextStyle(
                    color: isDark ? Colors.white54 : _kGreen700,
                    fontSize: 13,
                  ),
                ),
              ],
            )
          else if (error != null)
            Row(
              children: [
                const Icon(Icons.error_outline_rounded,
                    color: Colors.redAccent, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    error!,
                    style: const TextStyle(
                        color: Colors.redAccent, fontSize: 13),
                  ),
                ),
              ],
            )
          else if (summary != null) ...[
            _AiRow(
              icon: Icons.summarize_rounded,
              color: _kGreen700,
              label: 'สรุป',
              text: summary!.summary,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _AiRow(
              icon: Icons.warning_amber_rounded,
              color: const Color(0xFFF4A261),
              label: 'ผลข้างเคียง',
              text: summary!.sideEffects,
              isDark: isDark,
            ),
            const SizedBox(height: 10),
            _AiRow(
              icon: Icons.block_rounded,
              color: Colors.redAccent,
              label: 'คำเตือน',
              text: summary!.warnings,
              isDark: isDark,
            ),
          ],
        ],
      ),
    );
  }
}

class _AiRow extends StatelessWidget {
  const _AiRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.text,
    required this.isDark,
  });

  final IconData icon;
  final Color color;
  final String label, text;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$label: ',
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(
                  text: text,
                  style: TextStyle(
                    color: isDark ? Colors.white70 : const Color(0xFF2D4037),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}