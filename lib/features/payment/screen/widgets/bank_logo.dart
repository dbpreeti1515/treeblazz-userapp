
import 'package:flutter/material.dart';

class BankLogo extends StatelessWidget {
  const BankLogo({super.key, required this.url});
  final String url;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 30,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Image.asset(url, fit: BoxFit.cover),
    );
  }
}