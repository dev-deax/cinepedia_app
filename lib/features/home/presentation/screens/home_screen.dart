import 'package:cinepedia_app/features/home/presentation/widgets/widgets.dart';
import 'package:cinepedia_app/features/home/views/home_views/home_view.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';

  final Widget childView;

  const HomeScreen({required this.childView, super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: HomeView(),
      bottomNavigationBar: CustomNavigationBar(),
    );
  }
}
