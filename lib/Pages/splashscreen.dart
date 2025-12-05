import 'package:flutter/material.dart';

class splashscreen extends StatefulWidget {
  const splashscreen({super.key});

  @override
  State<splashscreen> createState() => _splashscreenState();
}

class _splashscreenState extends State<splashscreen> 
  with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 3));
    _fade = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();
    Future.delayed( Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: 
      FadeTransition(opacity: _fade, 
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset("assets/Raedo.png", width: 200, height: 200),
        ],
      ),),),
    );
  }
  }