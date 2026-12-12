import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:goal_reports/app_bloc_provider.dart';
import 'package:goal_reports/routing/app_routes.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBlocProvider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.loginRegister,
        routes: AppRoutes.getRoutes(),
      ),
    );
  }
}
