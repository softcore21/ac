import 'package:ac/core/utils/app_export.dart';

import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPreferences.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
/*
    ChangeNotifierProvider(create: (_) => LoadCartViewModel()),
* */
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoadCartViewModel(),
      child: ChangeNotifierProvider(
        create: (BuildContext context) {
          return OrderQtyViewModel();
        },
        child: ChangeNotifierProvider(
          create: (BuildContext context) {
            return BarcodeViewModel();
          },
          child: ChangeNotifierProvider(
            create: (BuildContext context) {
              return LoginViewModel();
            },
            child: GetMaterialApp(
              title: 'Aashi Collection',
              theme: AppTheme.lightTheme,
              debugShowCheckedModeBanner: false,
              navigatorKey: AppNavigator.navigatorKey,
              initialRoute: AppRoutes.splash,
              routes: AppRoutes.routes,
            ),
          ),
        ),
      ),
    );
  }
}
