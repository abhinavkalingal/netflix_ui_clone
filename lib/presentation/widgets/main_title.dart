import 'package:flutter/material.dart';
import 'package:netflix_clone/core/constants/size.dart';

class MainTextTitle extends StatelessWidget {
  const MainTextTitle({super.key, required this.title});
  // ignore: prefer_typing_uninitialized_variables
  final title;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    return Text(
      title,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.055),
    );
  }
}
