import 'package:flutter/material.dart';
import 'package:netflix_clone/presentation/Home/home_screen.dart';
import 'package:netflix_clone/presentation/downloads/widgets/screen_downloads.dart';
import 'package:netflix_clone/presentation/fast_laugh/fast_laugh.dart';
import 'package:netflix_clone/presentation/main_page/widgets/bottom_nav.dart';
import 'package:netflix_clone/presentation/new&Hot/new_and_hot.dart';
import 'package:netflix_clone/presentation/search/search.dart';

import '../../core/constants/size.dart';

class MainScreenPage extends StatelessWidget {
   MainScreenPage({super.key});
final _pages=[
  HomeScreen(),
  NewAndHot(),
  FastLaughScreen(),
  SearchScreen(),
  DownloadScreen()
];
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width=SizeConfig.width;
    final height=SizeConfig.height;
    return SafeArea(
      child: Scaffold(
        body:ValueListenableBuilder(valueListenable: indexChanged, builder: (context,int newIndex, _) {
          return _pages[newIndex];
        },),
        bottomNavigationBar: BottomNavigationWidget(),
      ),
    );
  }
}
