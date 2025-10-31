import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/presentation/new&Hot/widgets/coming_soon_widget.dart';
import 'package:netflix_clone/presentation/new&Hot/widgets/everyoneswatchingwidget.dart';

import '../../core/constants/size.dart';

class NewAndHot extends StatelessWidget {
  NewAndHot({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final width = SizeConfig.width;
    final height = SizeConfig.height;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(height * 0.135),
          child: AppBar(
            backgroundColor: Colors.black,

            elevation: 0,
            title: Text(
              'New & Hot',
              style: GoogleFonts.montserrat(
                fontSize: width * 0.07,
                fontWeight: FontWeight.bold,
              ),
            ),

            actions: [
              Icon(Icons.cast, size: width * 0.083),
              SizedBox(width: SizeConfig.width * 0.04),
              Container(
                width: SizeConfig.width * 0.075,
                height: SizeConfig.height * 0.035,
                color: Colors.blue,
              ),
              SizedBox(width: SizeConfig.width * 0.01),
            ],
            bottom: TabBar(
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(width * 0.0833),
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.black,
              labelStyle: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: width * 0.0444,
              ),
              isScrollable: true,
              tabAlignment: TabAlignment.center,
              indicatorColor: Colors.transparent,
              dividerColor: Colors.transparent,
              //labelPadding: EdgeInsets.symmetric(horizontal: 30),
              tabs: [
                Tab(text: '🍿 Coming Soon'),
                Tab(text: "👀 everyone's Watching"),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [_buildComingSoon(context), _buildEveryOnesWatching()],
        ),
      ),
    );
  }

  Widget _buildComingSoon(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.only(top: size.height * 0.0187),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: 10,
        itemBuilder: (context, index) => ComingSoonWidget(),
        separatorBuilder: (context, index) =>
            SizedBox(height: size.height * 0.0125),
      ),
    );
  }

  Widget _buildEveryOnesWatching() {
    return ListView.builder(
      itemBuilder: (context, index) => EveryOnesWatchingWidget(),

      itemCount: 10,
    );
  }
}
