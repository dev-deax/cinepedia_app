import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    return SafeArea(
        bottom: false,
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  Icon(Icons.movie_outlined, color: color.primary),
                  const SizedBox(width: 5),
                  Text('CinePedia', style: textStyle.titleMedium),
                  const Spacer(),
                  Icon(Icons.search, color: color.primary),
                ],
              ),
            )));
  }
}
