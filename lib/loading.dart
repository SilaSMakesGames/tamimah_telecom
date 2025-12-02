import 'package:flutter/material.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {

  Future<void> showHome() async{
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pushReplacementNamed(context, '/Home');
  }

  @override void initState()  {
    super.initState();
    showHome();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[900],
      body: Center(
        child: Image.network('https://ttct.net/assets/img/logo.png',
      )
      )
    );
  }



}
