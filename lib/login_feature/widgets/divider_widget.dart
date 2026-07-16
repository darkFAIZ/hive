import 'package:flutter/material.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.black12, thickness: 1.5)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text('or', style: TextStyle(color: Colors.black54)),
        ),
        Expanded(child: Divider(color: Colors.black12, thickness: 1.5)),
      ],
    );
  }
}
