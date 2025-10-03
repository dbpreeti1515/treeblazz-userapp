
import 'package:flutter/material.dart';

class BankLogo extends StatelessWidget {
  const BankLogo({super.key, required this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35,
      width: 35,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Image.asset(url, fit: BoxFit.contain),
    );
  }
}