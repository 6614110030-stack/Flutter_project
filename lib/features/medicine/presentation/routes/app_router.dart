import 'package:auto_route/auto_route.dart';
import 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends $AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: MedicineListRoute.page, initial: true),
        AutoRoute(page: ScanRoute.page),
        AutoRoute(page: MedicineDetailRoute.page),
        AutoRoute(page: AddMedicineRoute.page),
        AutoRoute(page: SettingsRoute.page),
        AutoRoute(page: ChatBotRoute.page),
      ];
}
