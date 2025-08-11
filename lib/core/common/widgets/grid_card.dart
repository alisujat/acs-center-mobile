import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:flutter/material.dart';

class CommonGridCard extends StatelessWidget {
  final String text;
  final String imageUrl;
  const CommonGridCard({super.key, required this.text, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Card(
        elevation: 5,
        shadowColor: Colors.blue,
        child: Container(
          color: Theme.of(context).colorScheme.onSecondary,
          height: SizeUtils.screenHeight(context) * 0.2,
          width: SizeUtils.screenWidth(context) * 0.2,
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 16.0, left: 8, right: 8),
                  child: SizedBox(
                    child: Image.asset(
                      imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: SizeUtils.screenHeight(context) * 0.04,
                width: SizeUtils.screenWidth(context),
                child: Center(child: Text(text)),
              )
            ],
          ),
        ));
  }
}
