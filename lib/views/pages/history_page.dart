import 'package:flutter/material.dart';
import 'package:hive/data/constants.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              itemCount: 16,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return exampleCard();
                } else {
                  return placeHolderCard();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget exampleCard() {
    return Container(
      margin: EdgeInsets.only(bottom: 12.0),
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 255, 183, 145),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Infrastructure', style: KTextStyle.historyTitle),
              Text('07 Aug 2025', style: KTextStyle.historyDate),
            ],
          ),
          Text(
            'Jl. Arjuna, Palmerah, West Jakarta City,\n11480, Indonesia',
            style: KTextStyle.historyParagraph,
          ),
        ],
      ),
    );
  }

  Widget placeHolderCard() {
    return Container(
      height: 70,
      margin: EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 255, 183, 145),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
