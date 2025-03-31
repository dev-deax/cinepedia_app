import 'package:flutter/material.dart';

class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({super.key});

  final messages = const [
    'Buscando películas',
    'Cargando películas',
    'Cargando populares',
    'Cargando próximos estrenos',
    'Ya casi...',
    'Esto esta tardando mas de lo esperado',
  ];

  Stream<String> getLoadingMessages() => Stream.periodic(const Duration(seconds: 1), (step) => messages[step % messages.length]).take(messages.length);

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Espere por favor...'),
        const SizedBox(
          height: 10,
        ),
        const CircularProgressIndicator(
          strokeWidth: 2,
        ),
        const SizedBox(
          height: 10,
        ),
        StreamBuilder(
          stream: getLoadingMessages(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            if (!snapshot.hasData) return const Text('Cargando...');
            return Text(snapshot.data);
          },
        ),
      ],
    ));
  }
}
