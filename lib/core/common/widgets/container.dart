import 'package:blog_app/core/common/widgets/card.dart';
import 'package:blog_app/core/common/widgets/grid_card.dart';
import 'package:flutter/material.dart';

class CommonContainer extends StatelessWidget {
  final double height;
  final double width;
  final Color? color;
  final String headingText;
  final String imageUrl;
  final bool isGridView;
  final String cardText;
  const CommonContainer(
      {super.key,
      required this.height,
      required this.width,
      this.color,
      required this.headingText,
      required this.imageUrl,
      this.isGridView = false,
      required this.cardText});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      color: color ?? Theme.of(context).colorScheme.onSecondary,
      child: Column(
        children: [
          Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  headingText,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
              )),
          // const Height(),
          Expanded(
            child: isGridView
                ? GridView.builder(
                    scrollDirection: Axis.horizontal,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // 2 columns
                      mainAxisSpacing: 10, // vertical spacing
                      crossAxisSpacing: 10, // horizontal spacing
                      childAspectRatio: 4 / 5, // width/height ratio
                    ),
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return CommonGridCard(text: cardText, imageUrl: imageUrl);
                    })
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return CommonCard(text: cardText, imageUrl: imageUrl);
                    }),
          )
        ],
      ),
    );
  }
}
