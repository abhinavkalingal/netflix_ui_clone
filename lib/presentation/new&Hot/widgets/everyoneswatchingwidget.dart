import 'package:flutter/material.dart';
import 'package:netflix_clone/presentation/new&Hot/widgets/coming_soon_widget.dart';

class EveryOnesWatchingWidget extends StatelessWidget {
  const EveryOnesWatchingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.only(
        left: size.width * 0.0258,
        right: size.width * 0.0278,
        top: size.width * 0.0187,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            'Friends',
            style: TextStyle(
              fontSize: size.width * 0.0611,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: size.height * 0.0163),
          Text(
            'This hit sitcom follows the merry misadventures of six 20-something pals as they navigate the pitfalls of work, life and love in 1990s Manhattan',
            style: TextStyle(fontSize: size.width * 0.0444, color: Colors.grey),
          ),
          SizedBox(height: size.height * 0.0875),
          Stack(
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
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 12,
            children: [
              SizedBox(height: size.height * 0.0187),
              Column(
                children: [
                  Icon(Icons.send, size: size.width * 0.0833),
                  Text(
                    'Share',
                    style: TextStyle(fontSize: size.width * 0.0472),
                  ),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.add, size: size.width * 0.0944),
                  Text(
                    'MyList',
                    style: TextStyle(fontSize: size.width * 0.0472),
                  ),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.play_arrow, size: size.width * 0.1),
                  Text('Play', style: TextStyle(fontSize: size.width * 0.0472)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
