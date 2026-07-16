import 'package:flutter/material.dart';

class KTextStyle {
  static const TextStyle title = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    letterSpacing: 1.5,
    color: Colors.black,
  );
  static const TextStyle subTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );
  static const TextStyle paragraph = TextStyle(
    fontSize: 14,
    color: Colors.black87,
  );
  static const TextStyle footerNormal = TextStyle(
    color: Colors.black54,
    fontSize: 12,
    height: 1.5,
  );
  static const TextStyle footerBold = TextStyle(
    color: Colors.black87,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle historyTitle = TextStyle(
    color: Color.fromARGB(255, 0, 91, 14),
    fontWeight: FontWeight.bold,
    fontSize: 24,
  );
  static const TextStyle historyDate = TextStyle(
    color: Color.fromARGB(255, 255, 139, 69),
    fontWeight: FontWeight.bold,
    fontSize: 24,
  );
  static const TextStyle historyParagraph = TextStyle(
    color: Color.fromARGB(255, 255, 139, 69),
    fontWeight: FontWeight.bold,
    fontSize: 14,
    height: 1.3,
  );
}
