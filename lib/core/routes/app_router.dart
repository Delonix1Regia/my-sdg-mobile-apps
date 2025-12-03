import 'package:auto_route/auto_route.dart';
import 'package:app1/view/widgets/main_wrapper.dart';

import 'package:app1/view/screens/splash_screen.dart';
import 'package:app1/view/screens/home_screen.dart';
import 'package:app1/view/screens/register_screen.dart';

import 'package:app1/view/screens/analytics_screen.dart';
import 'package:app1/view/screens/log_screen.dart';
import 'package:app1/view/screens/log_detail_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(
      page: MainRoute.page,
      children: [
        AutoRoute(page: HomeRoute.page, path: 'home'),
        AutoRoute(page: RegisterRoute.page, path: 'register'),
        AutoRoute(page: AnalyticsRoute.page, path: 'analytics'),
        AutoRoute(page: LogRoute.page, path: 'logs'),
        AutoRoute(page: LogDetailRoute.page, path: 'log-detail'),
      ],
    ),
  ];
}
