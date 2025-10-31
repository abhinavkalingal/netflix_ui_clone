import 'package:flutter/material.dart';
import 'package:netflix_clone/core/constants/size.dart';

class SearchTextTitle extends StatelessWidget {
  const SearchTextTitle({super.key, required this.title});
  final title;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    return Text(
      title,
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: width * 0.0611),
    );
  }
}
