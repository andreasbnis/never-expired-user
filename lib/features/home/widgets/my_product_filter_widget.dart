import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/configs/color_config.dart';
import '../../../shared/configs/route_config.dart';
import '../../../shared/configs/size_config.dart';
import '../../../shared/configs/text_style_config.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/router_parsing.dart';
import '../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../shared/widgets/buttons/normal_text_button_widget.dart';

class MyProductFilterWidget extends StatefulWidget {
  const MyProductFilterWidget({super.key});

  @override
  State<MyProductFilterWidget> createState() => _MyProductFilterWidgetState();
}

class _MyProductFilterWidgetState extends State<MyProductFilterWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: _onFilter,
          child: Container(
            padding: const EdgeInsets.all(8),
            width: context.width * 0.25,
            decoration: BoxDecoration(
              border: Border.all(
                color: ColorConfig.textGrey1,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "All",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyleConfig.description5.copyWith(
                      color: ColorConfig.black3,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: ColorConfig.textGrey1,
                )
              ],
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: InkWell(
            onTap: _onSearchProducts,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorConfig.textGrey1,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.search,
                    color: ColorConfig.textGrey1,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: Text(
                      context.locale.searchProducts,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyleConfig.description5.copyWith(
                        color: ColorConfig.black3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        InkWell(
          onTap: _onSort,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(
                color: ColorConfig.textGrey1,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(
              Icons.sort,
              color: ColorConfig.black3,
              textDirection: TextDirection.rtl,
            ),
          ),
        ),
      ],
    );
  }

  void _onFilter() async {
    // shwo bottom sheet
    await context.showDialog(
      child: SizedBox(
        height: context.height * 0.7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppBarWidget.bottomSheet(
              title: context.locale.filter,
              context: context,
              iconColor: Colors.black,
              titleColor: Colors.black,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.horizontalPadding,
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [],
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.horizontalPadding,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: NormalTextButtonWidget(
                      text: context.locale.reset,
                      backgroundColor: Colors.transparent,
                      borderColor: ColorConfig.main,
                      textColor: ColorConfig.main,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: NormalTextButtonWidget(
                      text: context.locale.confirm,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _onSearchProducts() {
    context.goNamed(RouteConfig.searchProduct.name);
  }

  void _onSort() {}
}
