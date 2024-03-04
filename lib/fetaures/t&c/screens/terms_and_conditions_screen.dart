import 'package:flutter/material.dart';
import 'package:tree_blazz_01/res/comman/my_appbar.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  static const String routeName = '/tandc';
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: MyAppBar(text: "Terms & Conditions"),
    );
  }
}
