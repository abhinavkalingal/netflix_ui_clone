import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:netflix_clone/presentation/widgets/main_title-card.dart';

import 'package:netflix_clone/presentation/widgets/number_title_card.dart';

import '../../core/constants/size.dart';

ValueNotifier<bool> scrollNotifier = ValueNotifier(true);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: ValueListenableBuilder(
        valueListenable: scrollNotifier,
        builder: (context, value, _) {
          return NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              final ScrollDirection direction = notification.direction;
              if (direction == ScrollDirection.reverse) {
                scrollNotifier.value = false;
              } else if (direction == ScrollDirection.forward) {
                scrollNotifier.value = true;
              }
              return true;
            },
            child: SafeArea(
              top: false,
              child: Stack(
                children: [
                  MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    child: ListView(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: width,
                              height: height * 0.7500,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://media.themoviedb.org/t/p/w600_and_h900_bestv2/kKwy8QiXyQocbDj4haUG0uD1SbF.jpg',
                                  ),
                                ),
                              ),
                            ),

                            Positioned(
                              bottom: height * 0.035,
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Column(
                                    children: [
                                      Icon(Icons.add, size: width * 0.0733),
                                      Text(
                                        'My List',
                                        style: TextStyle(
                                          fontSize: width * 0.045,
                                        ),
                                      ),
                                    ],
                                  ),
                                  TextButton.icon(
                                    style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all(
                                            Colors.white,
                                          ),
                                      foregroundColor:
                                          MaterialStateProperty.all(
                                            Colors.black,
                                          ),
                                      shape: MaterialStateProperty.all(
                                        RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            width * 0.0139,
                                          ),
                                        ),
                                      ),
                                    ),
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.play_arrow,
                                      size: width * 0.0733,
                                    ),
                                    label: Text(
                                      'Play',
                                      style: TextStyle(
                                        fontSize: width * 0.0556,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    children: [
                                      Icon(
                                        Icons.info_outline,
                                        size: width * 0.0733,
                                      ),
                                      Text(
                                        'Info',
                                        style: TextStyle(
                                          fontSize: width * 0.045,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        MainTitleCard(title: 'Released In The Past Year'),

                        MainTitleCard(title: 'Trending Now'),
                        NumberTitleCard(),
                        MainTitleCard(title: 'Tense Dramas'),
                        MainTitleCard(title: 'South Indian Cinema'),
                      ],
                    ),
                  ),

                  scrollNotifier.value == true
                      ? AnimatedOpacity(
                          opacity: 1,
                          duration: Duration(seconds: 2),
                          child: Container(
                            // color: Colors.black.withOpacity(0.3),
                            //duration: Duration(seconds: 0),
                            width: double.infinity,
                            // height: ,
                            // color: Colors.yellowAccent,
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: height * 0.0125,
                                  ),
                                  child: Row(
                                    children: [
                                      SizedBox(width: width * 0.0278),
                                      Image.asset(
                                        'assets/netflix.png',
                                        width: width * 0.1111,
                                        height: height * 0.0437,
                                        fit: BoxFit.cover,
                                      ),
                                      Spacer(),
                                      Icon(Icons.cast, size: width * 0.083),
                                      SizedBox(width: SizeConfig.width * 0.04),
                                      Container(
                                        width: SizeConfig.width * 0.075,
                                        height: SizeConfig.height * 0.035,
                                        color: Colors.blue,
                                      ),
                                      SizedBox(width: SizeConfig.width * 0.05),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: height * 0.0187,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Text(
                                        'Tv Shows',
                                        style: TextStyle(
                                          fontSize: width * 0.0444,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Text(
                                        'Movies',
                                        style: TextStyle(
                                          fontSize: width * 0.0444,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      PopupMenuButton<String>(
                                        onSelected: (value) {
                                          print(
                                            'Selected: $value',
                                          ); // You can handle selection logic here
                                        },
                                        itemBuilder: (BuildContext context) =>
                                            <PopupMenuEntry<String>>[
                                              PopupMenuItem<String>(
                                                value: 'Action',
                                                child: Text('Action'),
                                              ),
                                              PopupMenuItem<String>(
                                                value: 'Drama',
                                                child: Text('Drama'),
                                              ),
                                              PopupMenuItem<String>(
                                                value: 'Comedy',
                                                child: Text('Comedy'),
                                              ),
                                              PopupMenuItem<String>(
                                                value: 'Horror',
                                                child: Text('Horror'),
                                              ),
                                            ],
                                        child: Row(
                                          children: [
                                            Text(
                                              'Categories',
                                              style: TextStyle(
                                                fontSize: width * 0.0444,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Icon(Icons.arrow_drop_down),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : SizedBox(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
