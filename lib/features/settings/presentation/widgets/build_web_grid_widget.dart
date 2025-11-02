import 'package:flutter/material.dart';
import 'web_basic_data_card.dart';

class BuildWebGridWidget extends StatelessWidget {
  final List cards;
  const BuildWebGridWidget({super.key, required this.cards});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 2.0,
      ),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        return WebBasicDataCard(data: cards[index]);
      },
    );
  }
}
