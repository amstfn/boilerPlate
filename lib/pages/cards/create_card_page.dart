import 'package:flutter/material.dart';

class CreateCardPage extends StatelessWidget {
  const CreateCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Card'),
      ),
      body: const Center(
        child: Text('Create Card Page'),
      ),
    );
  }
}

