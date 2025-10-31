import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/core/constants/size.dart';
import 'package:netflix_clone/presentation/search/widgets/title.dart';

final imageUrl =
    'https://media.themoviedb.org/t/p/w1066_and_h600_bestv2/SPkEiZGxq5aHWQ2Zw7AITwSEo2.jpg';

class SearchIdleWidget extends StatelessWidget {
  const SearchIdleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    final height = SizeConfig.height;
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.0125),
          SearchTextTitle(title: 'Top Searches'),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => SearchTopItemsTile(),
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.0125),
              itemCount: 10,
              shrinkWrap: true,
            ),
          ),
        ],
      ),
    );
  }
}

class SearchTopItemsTile extends StatelessWidget {
  const SearchTopItemsTile({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Row(
      children: [
        Container(
          width: width * 0.4167,
          height: height * 0.1125,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * 0.0222),
            image: DecorationImage(
              image: AssetImage('assets/hor.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Expanded(
          child: Text(
            'Movie Name',
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.bold,
              fontSize: width * 0.0417,
            ),
          ),
        ),
        CircleAvatar(
          radius: width * 0.0556,
          backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: width * 0.0500,
            backgroundColor: Colors.black,
            child: Icon(CupertinoIcons.play_fill, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
