import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'setup_page.dart';
import 'home_page.dart';


class SplashPage extends StatefulWidget {
const SplashPage({super.key});


@override
State<SplashPage> createState() => _SplashPageState();
}


class _SplashPageState extends State<SplashPage> {
@override
void initState() {
super.initState();
Future.delayed(const Duration(milliseconds: 800), () {
final box = Hive.box('settings');
final name = box.get('username');
if (name == null) {
Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SetupPage()));
} else {
Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
}
});
}


@override
Widget build(BuildContext context) {
return const Scaffold(
body: Center(child: FlutterLogo(size: 120)),
);
}
}