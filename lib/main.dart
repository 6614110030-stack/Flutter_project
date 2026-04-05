import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'injection_container.dart';
import 'core/services/notification_service.dart';
import 'features/medicine/presentation/bloc/medicine_bloc.dart';
import 'features/medicine/presentation/bloc/scan_bloc.dart';
import 'features/medicine/presentation/cubit/settings_cubit.dart';
import 'features/medicine/presentation/cubit/language_cubit.dart';
import 'features/medicine/presentation/pages/medicine_list_page.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // โหลดไฟล์ .env ก่อนเริ่มต้นแอป
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    debugPrint("Warning: Could not load .env file. API functions may not work.");
  }

  await setupLocator();
  
  // Initialize notifications
  try {
    await sl<NotificationService>().initNotifications();
    print('✅ Notification service initialized');
    
    // Set notification callback to show dialog
    sl<NotificationService>().setOnNotificationTappedCallback(
      (String title, String body) {
        print('🔔 [CALLBACK] Notification callback triggered: title=$title, body=$body');
        // Show dialog with notification
        _showNotificationDialog(title, body);
      },
    );
    print('✅ Notification callback registered');
    
    debugPrint('✅ Notifications initialized');
  } catch (e) {
    debugPrint('⚠️ Error initializing notifications: $e');
  }
  
  runApp(const MyApp());
}

void _showNotificationDialog(String title, String body) {
  print('🔔 [DIALOG] _showNotificationDialog called with title=$title, body=$body');
  
  final context = navigatorKey.currentContext;
  if (context == null) {
    print('❌ [DIALOG] NavigatorKey context is NULL - cannot show dialog!');
    return;
  }
  
  print('✅ [DIALOG] Context found, attempting to show dialog...');
  
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final languageCubit = context.read<LanguageCubit>();
  
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (ctx) => AlertDialog(
      backgroundColor: isDark ? const Color(0xFF1C2B23) : Colors.white,
      title: Text(
        title,
        style: TextStyle(
          color: isDark ? Colors.white : const Color(0xFF0F1A15),
          fontWeight: FontWeight.w700,
        ),
      ),
      content: Text(
        body,
        style: TextStyle(
          color: isDark ? Colors.white70 : const Color(0xFF2D4037),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            print('🔔 [DIALOG] User tapped confirm');
            Navigator.pop(ctx);
          },
          child: Text(
            languageCubit.getString('confirm'),
            style: const TextStyle(color: Color(0xFF0D6E4E), fontWeight: FontWeight.w600),
          ),
        ),
      ],
    ),
  );
  print('✅ [DIALOG] Dialog displayed');
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MedicineBloc>(
          create: (context) => sl<MedicineBloc>()..add(LoadMedicines()),
        ),
        BlocProvider<ScanBloc>(
          create: (context) => sl<ScanBloc>(),
        ),
        BlocProvider<SettingsCubit>(
          create: (context) => sl<SettingsCubit>(),
        ),
        BlocProvider<LanguageCubit>(
          create: (context) => sl<LanguageCubit>(),
        ),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settingsState) {
          ThemeMode themeMode;
          switch (settingsState.theme) {
            case ThemeModeSetting.light:
              themeMode = ThemeMode.light;
              break;
            case ThemeModeSetting.dark:
              themeMode = ThemeMode.dark;
              break;
            case ThemeModeSetting.system:
              themeMode = ThemeMode.system;
              break;
          }

          return MaterialApp(
            navigatorKey: navigatorKey,
            title: 'MedPocket',
            debugShowCheckedModeBanner: false,
            themeMode: themeMode,
            theme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.blue,
              brightness: Brightness.light,
              cardTheme: CardThemeData(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorSchemeSeed: Colors.blue,
              brightness: Brightness.dark,
              cardTheme: CardThemeData(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
            home: const MedicineListPage(),
          );
        },
      ),
    );
  }
}
