import 'package:auto_route/auto_route.dart';
import 'package:mobile_ecomm_app/presentation/routes/app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends $AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, initial: true),
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: ProductDetailRoute.page),
        AutoRoute(page: CartRoute.page),
        AutoRoute(page: OrderSummaryRoute.page),
      ];
}
