import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'core/services/notification_service.dart';
import 'features/medicine/data/datasources/ai_remote_datasource.dart';
import 'features/medicine/data/datasources/mlkit_scan_datasource.dart';
import 'features/medicine/data/datasources/dio_interceptors.dart';
import 'features/medicine/data/datasources/reminder_local_datasource.dart';

import 'features/medicine/domain/usecases/add_medicine_usecase.dart';
import 'features/medicine/domain/usecases/get_medicines_usecase.dart';
import 'features/medicine/domain/usecases/get_ai_summary_usecase.dart';
import 'features/medicine/domain/usecases/scan_label_usecase.dart';
import 'features/medicine/domain/usecases/delete_medicine_usecase.dart';
import 'features/medicine/domain/usecases/edit_medicine_usecase.dart';
import 'features/medicine/domain/usecases/get_health_records_usecase.dart';
import 'features/medicine/domain/usecases/add_health_record_usecase.dart';
import 'features/medicine/domain/usecases/reminder_usecases.dart';
import 'features/medicine/presentation/bloc/medicine_bloc.dart';
import 'features/medicine/presentation/bloc/scan_bloc.dart';
import 'features/medicine/presentation/cubit/settings_cubit.dart';
import 'features/medicine/presentation/cubit/language_cubit.dart';

import 'features/medicine/data/datasources/medicine_local_datasource.dart';
import 'features/medicine/data/datasources/medicine_local_in_memory_datasource.dart';
import 'features/medicine/data/datasources/medicine_remote_datasource.dart';
import 'features/medicine/data/repositories/medicine_repository_impl.dart';
import 'features/medicine/data/repositories/reminder_repository_impl.dart';
import 'features/medicine/data/repositories/scan_repository_impl.dart';
import 'features/medicine/domain/repositories/medicine_repository.dart';
import 'features/medicine/domain/repositories/reminder_repository.dart';
import 'features/medicine/domain/repositories/scan_repository.dart';

final sl = GetIt.instance;

Future<void> setupLocator() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  
  // Setup Dio with interceptors for API calls
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
    dio.interceptors.add(LoggingInterceptor());
    dio.interceptors.add(ErrorInterceptor());
    return dio;
  });
  
  sl.registerLazySingleton<AiRemoteDataSource>(() => AiRemoteDataSourceImpl(sl<Dio>()));

  // DataSources
  // On web or for initial setup, we use InMemory to avoid Isar issues.
  if (kIsWeb) {
    sl.registerLazySingleton<MedicineLocalDataSource>(() => MedicineLocalInMemoryDataSource());
  } else {
    // For now, use In-Memory even on mobile to ensure it runs without Isar configuration errors.
    sl.registerLazySingleton<MedicineLocalDataSource>(() => MedicineLocalInMemoryDataSource());
  }
  
  sl.registerLazySingleton<MedicineRemoteDataSource>(() => MedicineRemoteDataSourceImpl(sl<Dio>()));
  sl.registerLazySingleton<MlKitScanDataSource>(() => MlKitScanDataSourceImpl());

  // Repositories
  sl.registerLazySingleton<MedicineRepository>(() => MedicineRepositoryImpl(
    localDataSource: sl<MedicineLocalDataSource>(),
    remoteDataSource: sl<MedicineRemoteDataSource>(),
  ));
  
  sl.registerLazySingleton<ScanRepository>(() => ScanRepositoryImpl(
    mlKitDataSource: sl<MlKitScanDataSource>(),
  ));
  
  sl.registerLazySingleton<ReminderRepository>(() => ReminderRepositoryImpl(
    localDataSource: sl<ReminderLocalDataSource>(),
  ));

  // Reminder DataSources
  sl.registerLazySingleton<ReminderLocalDataSource>(() => ReminderLocalDataSourceImpl());

  // Notification Service
  sl.registerLazySingleton(() => NotificationService());

  // UseCases
  sl.registerLazySingleton(() => AddMedicineUseCase(sl()));
  sl.registerLazySingleton(() => GetMedicinesUseCase(sl()));
  sl.registerLazySingleton(() => GetAiSummaryUseCase(sl()));
  sl.registerLazySingleton(() => ScanLabelUseCase(sl()));
  sl.registerLazySingleton(() => DeleteMedicineUseCase(sl()));
  sl.registerLazySingleton(() => EditMedicineUseCase(sl()));
  sl.registerLazySingleton(() => GetHealthRecordsUseCase(sl()));
  sl.registerLazySingleton(() => AddHealthRecordUseCase(sl()));
  
  // Reminder UseCases
  sl.registerLazySingleton(() => GetRemindersUseCase(sl()));
  sl.registerLazySingleton(() => AddReminderUseCase(sl()));
  sl.registerLazySingleton(() => UpdateReminderUseCase(sl()));
  sl.registerLazySingleton(() => DeleteReminderUseCase(sl()));
  sl.registerLazySingleton(() => GetAllRemindersUseCase(sl()));

  // BLoC / Cubit
  sl.registerFactory(() => MedicineBloc(
    getMedicines: sl(),
    addMedicine: sl(),
    deleteMedicine: sl(),
    editMedicine: sl(),
    getHealthRecords: sl(),
    addHealthRecord: sl(),
  ));
  sl.registerFactory(() => ScanBloc(scanLabelUseCase: sl()));
  sl.registerFactory(() => SettingsCubit());
  sl.registerFactory(() => LanguageCubit());
}
