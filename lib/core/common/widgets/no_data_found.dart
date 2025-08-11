import 'package:blog_app/core/common/widgets/text.dart';
import 'package:blog_app/core/utils/app_mediaquery.dart';
import 'package:flutter/material.dart';

class NoDataFound extends StatelessWidget {
  const NoDataFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: SizeUtils.screenWidth(context) * 0.5,
        height: SizeUtils.screenHeight(context) * 0.12,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              // width: SizeUtils.screenWidth(context) * 0.2,
              height: SizeUtils.screenHeight(context) * 0.09,
              child: Image.asset(
                'assets/images/no_data.png',
              ),
            ),
            const ReusableText(text: 'No Data Found'),
          ],
        ),
      ),
    );
  }
}
