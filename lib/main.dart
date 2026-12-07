import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/pages/dashboard_page.dart';
import 'package:todo/pages/login_page.dart';
import 'package:todo/utils/colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: onSurface,
      systemNavigationBarColor: onSurface,
      systemNavigationBarDividerColor: onSurface,
    ),
  );
  await dotenv.load();
  runApp(MyApp(token: prefs.getString('token')));
}

class MyApp extends StatelessWidget {
  final String? token;

  const MyApp({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Geist_Pixel",
        useMaterial3: true,
        colorScheme: .fromSeed(seedColor: primary),
      ),
      home: token == null ? LoginPage() : (JwtDecoder.isExpired(token!) ? const LoginPage() : DashboardPage(token: token!)),
    );
  }
}
