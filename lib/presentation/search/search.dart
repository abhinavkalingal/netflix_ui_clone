import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:netflix_clone/presentation/search/widgets/search_result.dart';

import '../../core/constants/size.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    // final width = SizeConfig.width;
    final height = SizeConfig.height;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(height * 0.0125),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CupertinoSearchTextField(
              backgroundColor: Colors.grey.withOpacity(0.5),
              prefixIcon: const Icon(CupertinoIcons.search, color: Colors.grey),
              suffixIcon: const Icon(
                CupertinoIcons.xmark_circle_fill,
                color: Colors.grey,
              ),
              style: TextStyle(color: Colors.white),
            ),

            //Expanded(child: SearchIdleWidget()),
            Expanded(child: SearchResultWidget()),
          ],
        ),
      ),
    );
  }
}
