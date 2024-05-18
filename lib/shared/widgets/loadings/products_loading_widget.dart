import 'package:flutter/material.dart';

import '../../configs/size_config.dart';
import '../../extensions/context_parsing.dart';
import 'shimmer_loading.dart';

class ProductsLoadingWidget extends StatelessWidget {
  final int itemCount;

  const ProductsLoadingWidget({
    super.key,
    this.itemCount = 10,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: itemCount,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      primary: false,
      separatorBuilder: (context, index) {
        return const SizedBox(
          height: 20,
        );
      },
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.horizontalPadding,
      ),
      itemBuilder: (context, index) {
        return SizedBox(
          height: 80,
          child: Row(
            children: [
              const ShimmerLoading.circular(
                height: 80,
                width: 70,
                shapeBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(6),
                  ),
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                child: Column(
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
                      height: 13,
                      width: context.width,
                      shapeBorder: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                      ),
                    ),
                    const Spacer(),
                    ShimmerLoading.circular(
                      height: 13,
                      width: context.width,
                      shapeBorder: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
