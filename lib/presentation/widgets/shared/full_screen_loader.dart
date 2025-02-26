import 'package:flutter/material.dart';

class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({super.key});

  Stream<String> getLoadingMessages() {
    final messages = <String>[
      'Espere por favor',
      'Cargando',
      'Cargando datos',
      'Cargando información',
      'Cargando información importante',
      'Cargando información importante para usted',
      'Cargando información importante para usted, espere por favor',
    ];

    return Stream.periodic(const Duration(milliseconds: 2500), (index) {
      return messages[index]; //% messages.length
    }).take(messages.length);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Espere por favor'),
          const SizedBox(height: 20),
          const CircularProgressIndicator(strokeWidth: 2),
          const SizedBox(height: 20),
          StreamBuilder(
            stream: getLoadingMessages(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const Text('Cargando');
              return Text(snapshot.data!);
            },
          ),
        ],
      ),
    );
  }
}
