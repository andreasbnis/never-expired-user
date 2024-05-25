import 'package:flutter/material.dart';

import '../../extensions/context_parsing.dart';
import 'shimmer_loading.dart';

class ListLoadingWidget extends StatelessWidget {
  final int itemCount;
  final ScrollPhysics? physics;
  final EdgeInsetsGeometry? padding;

  const ListLoadingWidget({
    super.key,
    this.itemCount = 10,
    this.physics,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: itemCount,
      physics: physics,
      shrinkWrap: true,
      primary: false,
      separatorBuilder: (context, index) {
        return const SizedBox(
          height: 20,
        );
      },
      padding: padding,
      itemBuilder: (context, index) {
        return Column(
          children: [
            ShimmerLoading.circular(
              height: 13,
              width: context.width,
              shapeBorder: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
              ),
            ),
            const SizedBox(
              height: 9,
            ),
            ShimmerLoading.circular(
              height: 20,
              width: context.width,
              shapeBorder: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
