import 'package:material_ui/material_ui.dart';
import 'package:otpapp/core/app.dart';
import 'package:otpapp/screen/home.dart';
import 'package:otpapp/util/color.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppCore.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jinwoo OTP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: primary)),
      home: HomeScreen(),
    );
  }
}
