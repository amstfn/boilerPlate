import 'package:flutter/material.dart';

class CardDetailPage extends StatelessWidget {
  final String cardId;

  const CardDetailPage({
    super.key,
    required this.cardId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Card Details'),
      ),
      body: Center(
        child: Text('Card Detail Page - ID: $cardId'),
      ),
    );
  }
}

