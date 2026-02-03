import 'package:flutter/material.dart';
import 'package:grafql/presentation/page/home_page/home_page.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await Future.delayed(Duration(seconds: 5));
      if(!mounted) return;
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => HomePage()));
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Column(
              children: [
                Lottie.asset(
                  'assets/animations/cat_json.json',
                  repeat: true,
                  width: 300,
                ),
              ],
            ),
            Column(
              children: [
                Lottie.asset(
                  'assets/animations/ghost.json',
                  repeat: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
