import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/core/constants/size.dart';

class VideoItemList extends StatelessWidget {
  const VideoItemList({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Stack(
      children: [
        // Background color
        Container(color: Colors.accents[index % Colors.accents.length]),

        // Bottom Center Controls
        Positioned(
          bottom: height * 0.0250,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Volume Button
              Padding(
                padding: EdgeInsets.only(left: height * 0.0200),
                child: CircleAvatar(
                  radius: width * 0.0583,
                  backgroundColor: Colors.black.withOpacity(0.3),
                  child: Icon(
                    Icons.volume_off,
                    size: height * .0338,
                    color: Colors.white,
                  ),
                ),
              ),

              // Right side icons
              Padding(
                padding: EdgeInsets.only(right: height * 0.0200),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: height * 0.0875,
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: width * 0.0833,
                            backgroundImage: NetworkImage(
                              'https://image.tmdb.org/t/p/w1280/tlqTdabozTVjWEPWUhDRITxKt6R.jpg',
                            ),
                          ),
                          Positioned(
                            right: width * 0.0278,
                            top: height * 0.0587,
                            child: Text(
                              'Ludo',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: width * 0.0500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.0250),
                    const VideoActionsWidget(
                      icon: Icons.emoji_emotions,
                      title: 'LOL',
                    ),
                    const VideoActionsWidget(icon: Icons.add, title: 'My List'),
                    const VideoActionsWidget(icon: Icons.share, title: 'Share'),
                    const VideoActionsWidget(
                      icon: Icons.play_arrow,
                      title: 'Play',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class VideoActionsWidget extends StatelessWidget {
  const VideoActionsWidget({
    super.key,
    required this.icon,
    required this.title,
  });
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: height * 0.0150),
      child: Column(
        children: [
          IconButton(
            icon: Icon(icon, size: width * 0.0944),
            onPressed: () {},
          ),
          Text(
            title,
            style: GoogleFonts.montserrat(
              fontSize: width * 0.0389,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
