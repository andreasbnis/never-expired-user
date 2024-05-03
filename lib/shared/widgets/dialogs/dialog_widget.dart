import 'package:flutter/material.dart';

import '../../extensions/context_parsing.dart';

class DialogWidget extends StatelessWidget {
  final String title;
  final String description;
  final Widget imageWidget;
  final Widget buttonWidget;

  const DialogWidget({
    super.key,
    required this.title,
    required this.description,
    required this.imageWidget,
    required this.buttonWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 285,
      padding: const EdgeInsets.only(
        left: 22,
        top: 22,
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 239,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      description,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 5,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: SafeArea(
                        top: false,
                        left: false,
                        right: false,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: buttonWidget,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: context.width * 0.45,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: imageWidget,
          ),
        ],
      ),
    );
  }
}
