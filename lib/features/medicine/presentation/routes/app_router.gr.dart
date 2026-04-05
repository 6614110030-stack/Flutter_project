// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i7;
import 'package:flutter/material.dart' as _i8;
import 'package:medpocket/features/medicine/domain/entities/medicine.dart'
    as _i9;
import 'package:medpocket/features/medicine/presentation/pages/add_medicine_page.dart'
    as _i1;
import 'package:medpocket/features/medicine/presentation/pages/chat_bot_page.dart'
    as _i2;
import 'package:medpocket/features/medicine/presentation/pages/medicine_detail_page.dart'
    as _i3;
import 'package:medpocket/features/medicine/presentation/pages/medicine_list_page.dart'
    as _i4;
import 'package:medpocket/features/medicine/presentation/pages/scan_page.dart'
    as _i5;
import 'package:medpocket/features/medicine/presentation/pages/settings_page.dart'
    as _i6;

abstract class $AppRouter extends _i7.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i7.PageFactory> pagesMap = {
    AddMedicineRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i1.AddMedicinePage(),
      );
    },
    ChatBotRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i2.ChatBotPage(),
      );
    },
    MedicineDetailRoute.name: (routeData) {
      final args = routeData.argsAs<MedicineDetailRouteArgs>();
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i3.MedicineDetailPage(
          key: args.key,
          medicine: args.medicine,
        ),
      );
    },
    MedicineListRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i4.MedicineListPage(),
      );
    },
    ScanRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i5.ScanPage(),
      );
    },
    SettingsRoute.name: (routeData) {
      return _i7.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i6.SettingsPage(),
      );
    },
  };
}

/// generated route for
/// [_i1.AddMedicinePage]
class AddMedicineRoute extends _i7.PageRouteInfo<void> {
  const AddMedicineRoute({List<_i7.PageRouteInfo>? children})
      : super(
          AddMedicineRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddMedicineRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}

/// generated route for
/// [_i2.ChatBotPage]
class ChatBotRoute extends _i7.PageRouteInfo<void> {
  const ChatBotRoute({List<_i7.PageRouteInfo>? children})
      : super(
          ChatBotRoute.name,
          initialChildren: children,
        );

  static const String name = 'ChatBotRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}

/// generated route for
/// [_i3.MedicineDetailPage]
class MedicineDetailRoute extends _i7.PageRouteInfo<MedicineDetailRouteArgs> {
  MedicineDetailRoute({
    _i8.Key? key,
    required _i9.Medicine medicine,
    List<_i7.PageRouteInfo>? children,
  }) : super(
          MedicineDetailRoute.name,
          args: MedicineDetailRouteArgs(
            key: key,
            medicine: medicine,
          ),
          initialChildren: children,
        );

  static const String name = 'MedicineDetailRoute';

  static const _i7.PageInfo<MedicineDetailRouteArgs> page =
      _i7.PageInfo<MedicineDetailRouteArgs>(name);
}

class MedicineDetailRouteArgs {
  const MedicineDetailRouteArgs({
    this.key,
    required this.medicine,
  });

  final _i8.Key? key;

  final _i9.Medicine medicine;

  @override
  String toString() {
    return 'MedicineDetailRouteArgs{key: $key, medicine: $medicine}';
  }
}

/// generated route for
/// [_i4.MedicineListPage]
class MedicineListRoute extends _i7.PageRouteInfo<void> {
  const MedicineListRoute({List<_i7.PageRouteInfo>? children})
      : super(
          MedicineListRoute.name,
          initialChildren: children,
        );

  static const String name = 'MedicineListRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}

/// generated route for
/// [_i5.ScanPage]
class ScanRoute extends _i7.PageRouteInfo<void> {
  const ScanRoute({List<_i7.PageRouteInfo>? children})
      : super(
          ScanRoute.name,
          initialChildren: children,
        );

  static const String name = 'ScanRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}

/// generated route for
/// [_i6.SettingsPage]
class SettingsRoute extends _i7.PageRouteInfo<void> {
  const SettingsRoute({List<_i7.PageRouteInfo>? children})
      : super(
          SettingsRoute.name,
          initialChildren: children,
        );

  static const String name = 'SettingsRoute';

  static const _i7.PageInfo<void> page = _i7.PageInfo<void>(name);
}
