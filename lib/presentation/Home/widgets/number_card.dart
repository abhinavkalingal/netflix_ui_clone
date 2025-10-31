import 'package:bordered_text/bordered_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/core/constants/size.dart';

class NumberCard extends StatelessWidget {
  const NumberCard({super.key, required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Stack(
      children: [
        Row(
          children: [
            SizedBox(width: 50, height: height * 0.2),
            Container(
              width: width * 0.3,
              height: height * height * 0.2,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(width * 0.0139),
                image: DecorationImage(
                  image: NetworkImage(
                    'https://image.tmdb.org/t/p/w1280/53dsJ3oEnBhTBVMigWJ9tkA5bzJ.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
        Positioned(
          left: 4,
          top: 22,
          child: BorderedText(
            strokeColor: Colors.white,
            strokeWidth: 4,
            child: Text(
              '${index + 1}',
              style: TextStyle(
                fontFamily: 'Captain Narrow',
                decoration: TextDecoration.none,

                fontSize: 130,

                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
