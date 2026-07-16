import 'package:flutter/material.dart';
import 'package:hive/data/constants.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: KTextStyle.footerNormal,
        children: [
          TextSpan(text: 'By clicking continue, you agree to our '),
          TextSpan(text: 'Terms of Service', style: KTextStyle.footerBold),
          TextSpan(text: '\nand '),
          TextSpan(text: 'Privacy Policy', style: KTextStyle.footerBold),
        ],
      ),
    );
  }
}
