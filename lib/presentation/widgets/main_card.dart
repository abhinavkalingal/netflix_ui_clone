import 'package:flutter/material.dart';
import 'package:netflix_clone/core/constants/size.dart';

class MainCard extends StatelessWidget {
  const MainCard({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Container(
      width: width * 0.27,
      height: height * 0.0,

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.0139),
        image: DecorationImage(
          image: NetworkImage(
            'https://image.tmdb.org/t/p/w1280/53dsJ3oEnBhTBVMigWJ9tkA5bzJ.jpg',
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
