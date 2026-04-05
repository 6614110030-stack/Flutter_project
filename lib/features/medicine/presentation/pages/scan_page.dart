import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:image_picker/image_picker.dart';
import '../bloc/scan_bloc.dart';
import '../cubit/language_cubit.dart';

const _kGreen900 = Color(0xFF0D6E4E);
const _kGreen700 = Color(0xFF1A8B63);
const _kGreen100 = Color(0xFFE6F4EE);

@RoutePage()
class ScanPage extends StatelessWidget {
  const ScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final languageCubit = context.read<LanguageCubit>();

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1A15) : const Color(0xFFF8FAF9),
      appBar: AppBar(
        backgroundColor: isDark ? const Color(0xFF0F1A15) : Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          languageCubit.getString('scan_medicine_label'),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : const Color(0xFF0F1A15),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
              height: 1,
              color: isDark ? Colors.white10 : const Color(0xFFE5EDE9)),
        ),
      ),
      body: BlocBuilder<ScanBloc, ScanState>(
        builder: (context, state) {
          if (state is ScanLoading) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(color: _kGreen700),
                  const SizedBox(height: 16),
                  Text(languageCubit.getString('scanning'), style: const TextStyle(color: _kGreen700)),
                ],
              ),
            );
          }

          if (state is ScanSuccess) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1C2B23) : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                          color: isDark
                              ? Colors.white10
                              : const Color(0xFFE5EDE9)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _kGreen100,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.check_circle_rounded,
                                  color: _kGreen700, size: 20),
                            ),
                            const SizedBox(width: 10),
                            Text(
                            languageCubit.getString('scan_successful'),
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: isDark ? Colors.white : const Color(0xFF0F1A15),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          state.result,
                          style: TextStyle(
                            color: isDark ? Colors.white70 : const Color(0xFF2D4037),
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _pickImageAndScan(context),
                      icon: const Icon(Icons.document_scanner_rounded),
                        label: Text(languageCubit.getString('scan_again'),
                            style: const TextStyle(fontWeight: FontWeight.w700)),
                      style: FilledButton.styleFrom(
                        backgroundColor: _kGreen900,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is ScanError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: Colors.redAccent.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.error_outline_rounded,
                          size: 36, color: Colors.redAccent),
                    ),
                    const SizedBox(height: 16),
                    Text(languageCubit.getString('scan_error'),
                        style: TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 16)),
                    const SizedBox(height: 8),
                    Text(languageCubit.getString('please_try_again'),
                        style: TextStyle(color: Colors.grey[500])),
                    const SizedBox(height: 20),
                    OutlinedButton.icon(
                      onPressed: () => _pickImageAndScan(context),
                      icon: const Icon(Icons.refresh_rounded),
                      label: Text(languageCubit.getString('retry')),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: _kGreen700),
                        foregroundColor: _kGreen700,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          // Idle state
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [_kGreen900, _kGreen700],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: _kGreen900.withOpacity(0.35),
                          blurRadius: 28,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.document_scanner_rounded,
                        color: Colors.white, size: 56),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    languageCubit.getString('scan_medicine_label'),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : const Color(0xFF0F1A15),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    languageCubit.getString('take_photo_medicine'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isDark ? Colors.white54 : const Color(0xFF6B7C74),
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: 200,
                    child: FilledButton.icon(
                      onPressed: () => _pickImageAndScan(context),
                      icon: const Icon(Icons.camera_alt_rounded),
                      label: Text(languageCubit.getString('start_scan'),
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 15)),
                      style: FilledButton.styleFrom(
                        backgroundColor: _kGreen900,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  Future<void> _pickImageAndScan(BuildContext context) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      context.read<ScanBloc>().add(StartScan(image.path));
    }
  }}