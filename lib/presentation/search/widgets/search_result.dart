import 'package:flutter/material.dart';
import 'package:netflix_clone/core/constants/size.dart';
import 'package:netflix_clone/presentation/search/widgets/title.dart';

final imageUrl =
    'https://image.tmdb.org/t/p/w1280/tlqTdabozTVjWEPWUhDRITxKt6R.jpg';

class SearchResultWidget extends StatelessWidget {
  const SearchResultWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    final height = SizeConfig.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SearchTextTitle(title: 'Movies & Tv'),
        SizedBox(height: height * 0.0125),
        Expanded(
          child: GridView.count(
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            crossAxisCount: 3,
            shrinkWrap: true,
            childAspectRatio: 1.2 / 1.7,
            children: List.generate(20, (index) {
              return Maincard();
            }),
          ),
        ),
      ],
    );
  }
}

class Maincard extends StatelessWidget {
  const Maincard({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    // final height = SizeConfig.height;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(width * 0.0167),
      ),
    );
  }
}
