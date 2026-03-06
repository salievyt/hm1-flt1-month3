import 'package:auto_route/auto_route.dart';
import 'package:hm1_month3/router/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter{

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: HomeView.page, initial: true),
    AutoRoute(page: CounterView.page)
  ];

}