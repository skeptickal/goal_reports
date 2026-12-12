import 'package:goal_reports/features/home/screens/home_screen.dart';
import 'package:goal_reports/features/login/screens/login_register_screen.dart';
import 'package:material_ui/material_ui.dart';

class AppRoutes {
  static const String home = '/home';
  static const String loginRegister = '/login-register';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const HomeScreen(),
      loginRegister: (context) => const LoginRegisterScreen(),
    };
  }
}
