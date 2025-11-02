import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'mobile_basic_data_card.dart';

class BuildMobileListWidget extends StatelessWidget {
  final List cards;
  const BuildMobileListWidget({super.key, required this.cards});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cards.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        return MobileBasicDataCard(data: cards[index]);
      },
    );
  }
}