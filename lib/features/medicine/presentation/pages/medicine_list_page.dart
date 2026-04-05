import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import '../bloc/medicine_bloc.dart';
import '../cubit/settings_cubit.dart';
import '../cubit/language_cubit.dart';
import 'add_medicine_page.dart';
import 'settings_page.dart';
import 'scan_page.dart';
import 'medicine_detail_page.dart';
import 'chat_bot_page.dart';
import '../../domain/entities/medicine.dart';

// ─── Color constants ───────────────────────────────────────────────────────────
const _kGreen900 = Color(0xFF0D6E4E);
const _kGreen700 = Color(0xFF1A8B63);
const _kGreen100 = Color(0xFFE6F4EE);
const _kGrey50   = Color(0xFFF8FAF9);
const _kText     = Color(0xFF0F1A15);
const _kSubtext  = Color(0xFF6B7C74);

@RoutePage()
class MedicineListPage extends StatefulWidget {
  const MedicineListPage({super.key});

  @override
  State<MedicineListPage> createState() => _MedicineListPageState();
}

class _MedicineListPageState extends State<MedicineListPage>
    with TickerProviderStateMixin {
  int _currentTab = 0;
  late final AnimationController _fabAnim;

  @override
  void initState() {
    super.initState();
    _fabAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    )..forward();
  }

  @override
  void dispose() {
    _fabAnim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocBuilder<LanguageCubit, LanguageSetting>(
      builder: (context, languageState) {
        final pages = [
          _DashboardTab(
            onAddTap: () => _showAddForm(context),
            onSeeAllTap: () => setState(() => _currentTab = 1),
          ),
          _MedicineListTab(onAddTap: () => _showAddForm(context)),
          ScanPage(),
          ChatBotPage(),
          const SettingsPage(),
        ];

        return Scaffold(
          backgroundColor: isDark ? theme.colorScheme.background : _kGrey50,
          body: IndexedStack(index: _currentTab, children: pages),
          bottomNavigationBar: _BottomNav(
            currentIndex: _currentTab,
            onTap: (i) => setState(() => _currentTab = i),
            isDark: isDark,
          ),
        );
      },
    );
  }

  void _showAddForm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<MedicineBloc>(),
        child: const AddMedicinePage(),
      ),
    );
  }
}

// ─── Bottom Navigation ────────────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.currentIndex,
    required this.onTap,
    required this.isDark,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final languageCubit = context.read<LanguageCubit>();
    
    final items = [
      (Icons.home_rounded,        Icons.home_outlined,        languageCubit.getString('home')),
      (Icons.medication_rounded,  Icons.medication_outlined,  languageCubit.getString('my_medicines')),
      (Icons.document_scanner,   Icons.document_scanner_outlined, languageCubit.getString('scan')),
      (Icons.smart_toy_rounded,   Icons.smart_toy_outlined,   languageCubit.getString('medbot')),
      (Icons.settings_rounded,   Icons.settings_outlined,    languageCubit.getString('settings')),
    ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C2420) : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? Colors.white10 : const Color(0xFFE5EDE9),
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final isActive = currentIndex == i;
              final item = items[i];
              return _NavItem(
                activeIcon: item.$1,
                inactiveIcon: item.$2,
                label: item.$3,
                isActive: isActive,
                isDark: isDark,
                onTap: () => onTap(i),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.activeIcon,
    required this.inactiveIcon,
    required this.label,
    required this.isActive,
    required this.isDark,
    required this.onTap,
  });

  final IconData activeIcon, inactiveIcon;
  final String label;
  final bool isActive, isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isActive ? 16 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? (isDark ? _kGreen900.withOpacity(0.25) : _kGreen100)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive ? activeIcon : inactiveIcon,
              size: 22,
              color: isActive
                  ? _kGreen900
                  : (isDark ? Colors.white38 : _kSubtext),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              child: isActive
                  ? Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Text(
                        label,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: _kGreen900,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Dashboard Tab ────────────────────────────────────────────────────────────
class _DashboardTab extends StatelessWidget {
  const _DashboardTab({required this.onAddTap, required this.onSeeAllTap});
  final VoidCallback onAddTap;
  final VoidCallback onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return CustomScrollView(
      slivers: [
        _MedAppBar(onAddTap: onAddTap),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _WelcomeCard(isDark: isDark),
                const SizedBox(height: 20),
                BlocBuilder<MedicineBloc, MedicineState>(
                  builder: (context, state) {
                    final total = state is MedicineLoaded
                        ? state.medicines.length
                        : 0;
                    return _StatsRow(total: total, isDark: isDark);
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.read<LanguageCubit>().getString('recent_medicines'),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: isDark ? Colors.white : _kText,
                      ),
                    ),
                    TextButton(
                      onPressed: onSeeAllTap,
                      child: Text(
                        context.read<LanguageCubit>().getString('see_all'),
                        style: const TextStyle(color: _kGreen700, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
        BlocBuilder<MedicineBloc, MedicineState>(
          builder: (context, state) {
            if (state is MedicineLoading) {
              return const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (state is MedicineLoaded) {
              final meds = state.medicines.take(6).toList();
              if (meds.isEmpty) {
                return SliverFillRemaining(
                  child: _EmptyState(
                    onAddTap: onAddTap,
                    languageCubit: context.read<LanguageCubit>(),
                  ),
                );
              }
              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) => _MedGridCard(
                      medicine: meds[i],
                      onTap: () => _showDetail(ctx, meds[i]),
                    ),
                    childCount: meds.length,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                ),
              );
            }
            return const SliverToBoxAdapter();
          },
        ),
      ],
    );
  }

  void _showDetail(BuildContext context, Medicine med) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (_, ctrl) => ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: MedicineDetailPage(medicine: med),
        ),
      ),
    );
  }
}

// ─── SliverAppBar ─────────────────────────────────────────────────────────────
class _MedAppBar extends StatelessWidget {
  const _MedAppBar({required this.onAddTap});
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCubit = context.read<LanguageCubit>();

    return SliverAppBar(
      pinned: true,
      expandedHeight: 0,
      backgroundColor: isDark ? const Color(0xFF0F1A15) : _kGreen900,
      elevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.medical_services_rounded,
                color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),
          Text(
            languageCubit.getString('app_name'),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 20,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ),
      actions: [
        BlocBuilder<SettingsCubit, SettingsState>(
          builder: (ctx, state) => IconButton(
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              color: Colors.white70,
            ),
            onPressed: () {
              ctx.read<SettingsCubit>().setTheme(
                    isDark ? ThemeModeSetting.light : ThemeModeSetting.dark,
                  );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: FilledButton.icon(
            onPressed: onAddTap,
            icon: const Icon(Icons.add_rounded, size: 18),
            label: Text(context.read<LanguageCubit>().getString('add_medicine'),
                style: const TextStyle(fontWeight: FontWeight.w700)),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: _kGreen900,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Welcome card ─────────────────────────────────────────────────────────────
class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final languageCubit = context.read<LanguageCubit>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_kGreen900, _kGreen700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _kGreen900.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome, color: Colors.white, size: 12),
                    const SizedBox(width: 4),
                    Text(languageCubit.getString('ai_smart'),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            languageCubit.getString('medicine_overview'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            languageCubit.getString('manage_wisely'),
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stats Row ────────────────────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.total, required this.isDark});
  final int total;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final languageCubit = context.read<LanguageCubit>();
    
    return BlocBuilder<MedicineBloc, MedicineState>(
      builder: (context, state) {
        final total = state is MedicineLoaded ? state.medicines.length : 0;
        int medicineTypes = 0;
        if (state is MedicineLoaded && state.medicines.isNotEmpty) {
          medicineTypes = state.medicines.map((m) => m.category).toSet().length;
        }
        final stats = [
          (languageCubit.getString('total_medicines'),   total.toString(), Icons.medication_liquid_rounded, _kGreen900),
          (languageCubit.getString('medicine_types'),    medicineTypes.toString(),              Icons.category_rounded,           const Color(0xFF0077B6)),
          (languageCubit.getString('ai_summary'),     '0',              Icons.auto_awesome_rounded,       const Color(0xFF7B2FBE)),
          (languageCubit.getString('alerts'),   '0',              Icons.notifications_rounded,      const Color(0xFFF4A261)),
        ];

        return Row(
          children: stats.asMap().entries.map((e) {
            final i = e.key;
            final s = e.value;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
                child: _StatChip(
                  label: s.$1,
                  value: s.$2,
                  icon: s.$3,
                  color: s.$4,
                  isDark: isDark,
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.isDark,
  });

  final String label, value;
  final IconData icon;
  final Color color;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C2B23) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: isDark ? Colors.white10 : const Color(0xFFE5EDE9)),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: isDark ? Colors.white : _kText,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isDark ? Colors.white54 : _kSubtext,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Medicine Grid Card ───────────────────────────────────────────────────────
class _MedGridCard extends StatelessWidget {
  const _MedGridCard({required this.medicine, required this.onTap});
  final Medicine medicine;
  final VoidCallback onTap;

  static const _catColors = {
    'ยาแก้ปวด':    Color(0xFFFFF3E0),
    'ยาปฏิชีวนะ':  Color(0xFFE3F2FD),
    'วิตามิน':      Color(0xFFE8F5E9),
    'ยาลดกรด':     Color(0xFFF3E5F5),
  };
  static const _catIconColors = {
    'ยาแก้ปวด':    Color(0xFFE65100),
    'ยาปฏิชีวนะ':  Color(0xFF0D47A1),
    'วิตามิน':      Color(0xFF1B5E20),
    'ยาลดกรด':     Color(0xFF4A148C),
  };
  static const _catIcons = {
    'ยาแก้ปวด':    Icons.medication_rounded,
    'ยาปฏิชีวนะ':  Icons.biotech_rounded,
    'วิตามิน':      Icons.star_rounded,
    'ยาลดกรด':     Icons.science_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cat = medicine.category;
    final bg = _catColors[cat] ?? _kGreen100;
    final iconColor = _catIconColors[cat] ?? _kGreen900;
    final icon = _catIcons[cat] ?? Icons.medication_outlined;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1C2B23) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: isDark ? Colors.white10 : const Color(0xFFE5EDE9)),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 90,
              decoration: BoxDecoration(
                color: isDark ? Colors.white10 : bg,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(18)),
              ),
              child: Center(
                child: Icon(icon, size: 44, color: iconColor),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: isDark
                          ? iconColor.withOpacity(0.2)
                          : bg,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      cat,
                      style: TextStyle(
                        color: iconColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    medicine.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: isDark ? Colors.white : _kText,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    medicine.dosage,
                    style: TextStyle(
                      color: isDark ? Colors.white54 : _kSubtext,
                      fontSize: 11,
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
}

// ─── Empty State ──────────────────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAddTap, required this.languageCubit});
  final VoidCallback onAddTap;
  final LanguageCubit languageCubit;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: _kGreen100,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.medication_outlined,
                  size: 40, color: _kGreen700),
            ),
            const SizedBox(height: 16),
            Text(
              languageCubit.getString('no_medicines_yet'),
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w700, color: _kText),
            ),
            const SizedBox(height: 8),
            Text(
              languageCubit.getString('manage_and_search_medicines'),
              style: TextStyle(color: _kSubtext, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onAddTap,
              icon: const Icon(Icons.add_rounded),
              label: Text(languageCubit.getString('add_first_medicine'),
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              style: FilledButton.styleFrom(
                backgroundColor: _kGreen900,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Medicine List Tab ────────────────────────────────────────────────────────
class _MedicineListTab extends StatefulWidget {
  const _MedicineListTab({required this.onAddTap});
  final VoidCallback onAddTap;

  @override
  State<_MedicineListTab> createState() => _MedicineListTabState();
}

class _MedicineListTabState extends State<_MedicineListTab> {
  String _selectedCatKey = 'all';
  final _search = TextEditingController();

  static const _catKeys = ['all', 'pain_reliever', 'antibiotic', 'vitamin', 'acid_reducer', 'other'];
  static const _catValues = {
    'all': null,
    'pain_reliever': 'ยาแก้ปวด',
    'antibiotic': 'ยาปฏิชีวนะ',
    'vitamin': 'วิตามิน',
    'acid_reducer': 'ยาลดกรด',
    'other': 'อื่นๆ',
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCubit = context.read<LanguageCubit>();

    return CustomScrollView(
      slivers: [
        _MedAppBar(onAddTap: widget.onAddTap),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  languageCubit.getString('all_medicines'),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : _kText,
                  ),
                ),
                Text(
                  languageCubit.getString('manage_and_search_medicines'),
                  style: TextStyle(color: _kSubtext, fontSize: 13),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: languageCubit.getString('search_medicine_hint'),
                    hintStyle: TextStyle(color: _kSubtext, fontSize: 14),
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: _kSubtext, size: 20),
                    filled: true,
                    fillColor:
                        isDark ? const Color(0xFF1C2B23) : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                          color: isDark
                              ? Colors.white12
                              : const Color(0xFFE5EDE9)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(
                          color: isDark
                              ? Colors.white12
                              : const Color(0xFFE5EDE9)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: _kGreen700, width: 1.5),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _catKeys.map((catKey) {
                        final label = languageCubit.getString('category_$catKey');
                        final sel = catKey == _selectedCatKey;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedCatKey = catKey),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: sel
                                  ? _kGreen900
                                  : (isDark
                                      ? const Color(0xFF1C2B23)
                                      : Colors.white),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: sel
                                    ? _kGreen900
                                    : (isDark
                                        ? Colors.white12
                                        : const Color(0xFFE5EDE9)),
                              ),
                            ),
                            child: Text(
                              label,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: sel
                                    ? Colors.white
                                    : (isDark ? Colors.white70 : _kSubtext),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
        BlocBuilder<MedicineBloc, MedicineState>(
          builder: (context, state) {
            if (state is MedicineLoading) {
              return const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()));
            }
            if (state is MedicineLoaded) {
              var meds = state.medicines;
              final selectedCategoryValue = _catValues[_selectedCatKey];
              if (selectedCategoryValue != null) {
                meds = meds
                    .where((m) => m.category == selectedCategoryValue)
                    .toList();
              }
              if (_search.text.isNotEmpty) {
                meds = meds
                    .where((m) => m.name
                        .toLowerCase()
                        .contains(_search.text.toLowerCase()))
                    .toList();
              }
              if (meds.isEmpty) {
                return SliverFillRemaining(
                    child: _EmptyState(
                      onAddTap: widget.onAddTap,
                      languageCubit: context.read<LanguageCubit>(),
                    ));
              }
              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) => _MedGridCard(
                      medicine: meds[i],
                      onTap: () => _showDetail(ctx, meds[i]),
                    ),
                    childCount: meds.length,
                  ),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                ),
              );
            }
            return const SliverToBoxAdapter();
          },
        ),
      ],
    );
  }

  void _showDetail(BuildContext context, Medicine med) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (_, ctrl) => ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: MedicineDetailPage(medicine: med),
        ),
      ),
    );
  }
}