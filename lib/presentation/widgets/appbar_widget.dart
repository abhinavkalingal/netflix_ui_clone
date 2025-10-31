
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/core/constants/size.dart';

class AppbarWidget extends StatelessWidget {
  const AppbarWidget({super.key,required this.title});
final String title;
  @override
  Widget build(BuildContext context) {

    SizeConfig.init(context);
    final width=SizeConfig.width;
    final height=SizeConfig.height;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: SizeConfig.width*0.03,vertical: height*0.007),
      child: Row(
        children: [
          Expanded(child: Text(title,style:GoogleFonts.montserrat(
              fontSize: width*0.07,
              fontWeight: FontWeight.bold
          ) ,),),
          Icon(Icons.cast,size: width*0.083,),
          SizedBox(width: SizeConfig.width*0.04,),
          Container(
            width: SizeConfig.width*0.075,
            height: SizeConfig.height*0.035,
            color: Colors.blue,
          ),
          SizedBox(width: SizeConfig.width*0.01,),
        ],
      ),
    );
  }
}
