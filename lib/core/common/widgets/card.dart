import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:flutter/material.dart';

class CommonCard extends StatelessWidget {
  final String text;
  final String imageUrl;
  const CommonCard({super.key, required this.text, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Card(
        elevation: 5,
        shadowColor: Colors.blue,
        child: Container(
          color: Theme.of(context).colorScheme.onSecondary,
          width: SizeUtils.screenWidth(context) * 0.3,
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(imageUrl == '' ? 16 : 4.0),
                  child: SizedBox(
                    width: SizeUtils.screenWidth(context) * 0.3,
                    child: imageUrl == ''
                        ? const Center(child: Text('No Preview Image'))
                        : Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
              SizedBox(
                height: SizeUtils.screenHeight(context) * 0.06,
                width: SizeUtils.screenWidth(context),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Center(
                      child: Text(text.length > 12
                          ? '${text.substring(0, 10)}..'
                          : text)),
                ),
              )
            ],
          ),
        ));
  }
}
