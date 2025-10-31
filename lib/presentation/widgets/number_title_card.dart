import 'package:flutter/material.dart';
import 'package:netflix_clone/core/constants/size.dart';

import 'package:netflix_clone/presentation/Home/widgets/number_card.dart';
import 'package:netflix_clone/presentation/widgets/main_title.dart';

class NumberTitleCard extends StatelessWidget {
  const NumberTitleCard({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.0278),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MainTextTitle(title: 'Top 10 TV Shows in Indi Today'),
          SizedBox(height: height * 0.0125),
          LimitedBox(
            maxHeight: height * 0.2,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => NumberCard(index: index),
              separatorBuilder: (context, index) =>
                  SizedBox(width: width * 0.0417),
              itemCount: 10,
            ),
          ),
        ],
      ),
    );
  }
}
