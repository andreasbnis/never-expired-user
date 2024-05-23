import 'package:flutter/material.dart';

import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/widgets/loadings/shimmer_loading.dart';

class ProfileLoadingWidget extends StatelessWidget {
  const ProfileLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShimmerLoading.circular(
          height: 20,
          width: context.width,
          shapeBorder: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
          ),
        ),
        const SizedBox(
          height: 3,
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
  }
}
