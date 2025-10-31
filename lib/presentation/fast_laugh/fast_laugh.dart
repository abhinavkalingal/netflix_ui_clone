import 'package:flutter/material.dart';
import 'package:netflix_clone/presentation/fast_laugh/widgets/video_item_list.dart';

import '../../core/constants/size.dart';

class FastLaughScreen extends StatelessWidget {
  const FastLaughScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    // final width = SizeConfig.width;
    //final height = SizeConfig.height;
    return Scaffold(
      body: PageView(
        scrollDirection: Axis.vertical,
        children: List.generate(20, (index) => VideoItemList(index: index)),
      ),
    );
  }
}
