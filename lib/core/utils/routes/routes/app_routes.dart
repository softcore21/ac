import 'package:ac/core/utils/app_export.dart';
import 'package:ac/presentation/summary_screen/summary_screen.dart';


class AppRoutes {
  static const String splash = '/splash-screen';
  static const String login = '/login';
  static const String scanner = '/scan-book';
  static const String history = '/history';
  static const String home = '/home';
  static const String quantityScreen = '/OrderQtyScreen';
  static const String cartScreen = '/DisplayCartScreen';
  static const String summaryScreen = '/SummaryScreen';

  static Map<String, WidgetBuilder> get routes => {
    login: (context) => const LoginScreen(),
    scanner: (context) => const QRScanPage(),
    splash: (context) => const WelcomeScreen(),
    home: (context) => const HomeScreen(),
    cartScreen: (context) => const DisplayCartScreen(),
    quantityScreen: (context) {
      final designs =
          ModalRoute.of(context)!.settings.arguments as List<Design>;

      return OrderQtyScreen(designs: designs);
    },
    summaryScreen: (context) {
      final designs =
          ModalRoute.of(context)!.settings.arguments as List<Design>;

      return SummaryScreen(designs: designs);
    },
  };
}
