import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:netflix_clone/presentation/widgets/appbar_widget.dart';

import '../../../core/constants/size.dart';

class DownloadScreen extends StatelessWidget {
  DownloadScreen({super.key});
  final _widgetList = [_SmartDownloads(), Section2(), Section3()];

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    final height = SizeConfig.height;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height * 0.0635),
        child: AppbarWidget(title: 'Downloads'),
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(height * 0.0125),
        itemBuilder: (context, index) => _widgetList[index],
        separatorBuilder: (context, index) => SizedBox(height: height * 0.0313),
        itemCount: _widgetList.length,
      ),
    );
  }
}

class _SmartDownloads extends StatelessWidget {
  const _SmartDownloads();

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;

    return Row(
      children: [
        Icon(Icons.settings),
        SizedBox(width: width * 0.02),
        Text(
          'Smart Downloads',
          style: GoogleFonts.montserrat(
            fontSize: width * 0.045,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class DownloadImageWidget extends StatelessWidget {
  const DownloadImageWidget({
    super.key,
    this.angle = 0,
    required this.images,
    required this.margin,
    this.heightt,
  });

  final double angle;
  final String images;
  final EdgeInsets margin;
  final double? heightt;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Transform.rotate(
      angle: angle * pi / 180,
      child: Container(
        width: width * 0.42,
        height: heightt ?? height * 0.25,
        margin: margin,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.015),
          //color: Colors.red,
          image: DecorationImage(
            image: NetworkImage(images),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

class Section2 extends StatelessWidget {
  Section2({super.key});
  final images = [
    'https://image.tmdb.org/t/p/w1280/tlqTdabozTVjWEPWUhDRITxKt6R.jpg',
    'https://image.tmdb.org/t/p/w1280/53dsJ3oEnBhTBVMigWJ9tkA5bzJ.jpg',
    'https://image.tmdb.org/t/p/w1280/n1rxZ4wovf7BYhLNwCqde8I3I2N.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Column(
      children: [
        Text(
          'Introducing Downloads For You',
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(
            fontSize: width * 0.055,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: height * 0.0125),
        Text(
          "We download a personalized selection of \n movies and Shows for you,So there's\n  always something to watch on your\n device",
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(
            fontSize: width * 0.0444,
            color: Colors.grey,
          ),
        ),
        SizedBox(
          //margin: EdgeInsets.only(left: width * 0.11, right: width * 0.11),
          height: width,
          width: width,

          child: Stack(
            alignment: Alignment.center,
            children: [
              CircleAvatar(
                radius: width * 0.4,
                backgroundColor: Colors.grey.withOpacity(0.5),
              ),

              DownloadImageWidget(
                images: images[0],
                angle: 22,
                margin: EdgeInsets.only(
                  left: width * 0.4,
                  bottom: height * 0.06,
                ),
              ),
              DownloadImageWidget(
                images: images[1],
                angle: -22,
                margin: EdgeInsets.only(
                  right: width * 0.4,
                  bottom: height * 0.06,
                ),
              ),
              DownloadImageWidget(
                images: images[2],
                angle: 0,
                margin: EdgeInsets.only(top: 0),
                heightt: height * 0.29,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class Section3 extends StatelessWidget {
  const Section3({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: SizedBox(
            width: double.infinity,
            child: MaterialButton(
              color: Colors.indigoAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(width * 0.015),
              ),
              onPressed: () {},
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.0125),
                child: Text(
                  'Set Up',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.055,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: height * 0.0125),
        MaterialButton(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(width * 0.015),
          ),
          onPressed: () {},
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: height * 0.0125),
            child: Text(
              'See what you can download',
              style: TextStyle(
                color: Colors.black,
                fontSize: width * 0.05,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
