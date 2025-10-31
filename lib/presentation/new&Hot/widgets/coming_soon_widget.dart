import 'package:flutter/material.dart';

final imageUrl =
    'https://media.themoviedb.org/t/p/w1066_and_h600_bestv2/SPkEiZGxq5aHWQ2Zw7AITwSEo2.jpg';

class ComingSoonWidget extends StatelessWidget {
  const ComingSoonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Row(
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: size.width * 0.13,
          height: size.height * 0.5625,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'FEB',
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '11',

                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0,
                  fontSize: size.width * 0.0833,
                ),
              ),
            ],
          ),
        ),
        Column(
          children: [
            SizedBox(
              height: size.height * 0.5625,
              width: size.width - size.width * 0.13,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: size.height * 0.2375,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Image.network(imageUrl, fit: BoxFit.cover),
                        Positioned(
                          bottom: size.height * 0.0125,
                          right: size.width * 0.0278,
                          child: CircleAvatar(
                            radius: size.width * 0.05,
                            backgroundColor: Colors.black.withOpacity(0.3),
                            child: Icon(
                              Icons.volume_off,
                              size: size.height * .03,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'TALL GIRL 2',
                        style: TextStyle(
                          letterSpacing: -3,
                          fontSize: size.width * 0.1111,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              Icon(
                                Icons.notifications,
                                size: size.width * 0.0722,
                              ),
                              Text(
                                'Remind me',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: size.width * 0.0278),
                              ),
                            ],
                          ),
                          SizedBox(width: size.width * 0.0278),
                          Column(
                            children: [
                              Icon(
                                Icons.info_outline,
                                size: size.width * 0.0722,
                              ),
                              Text(
                                'Info',
                                style: TextStyle(fontSize: size.width * 0.0278),
                              ),
                            ],
                          ),
                          SizedBox(width: size.width * 0.0278),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    'Coming on Friday',
                    style: TextStyle(fontSize: size.width * 0.0444),
                  ),
                  Text(
                    'TALL GIRL 2',
                    style: TextStyle(
                      fontSize: size.width * 0.0500,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: size.height * 0.0163),
                  Text(
                    'Landing the lead in the school musical is a\n dream come true for Jodi, until the pressure\n sends her confidence -- and her relationship--\n into a tailspin',
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      fontSize: size.width * 0.0417,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
