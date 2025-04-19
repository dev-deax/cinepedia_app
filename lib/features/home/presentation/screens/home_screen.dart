import 'package:cinepedia_app/features/home/presentation/widgets/widgets.dart';
import 'package:cinepedia_app/features/home/views/views.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';

  const HomeScreen({super.key, required this.pageIndex});

  final int pageIndex;

  final List<Widget> pages = const [
    HomeView(),
    PopularView(),
    FavoritesView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: pageIndex, children: pages),
      bottomNavigationBar: CustomNavigationBar(currentIndex: pageIndex),
    );
  }
}
