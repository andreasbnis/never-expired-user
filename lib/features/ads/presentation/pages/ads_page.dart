import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/extensions/context_parsing.dart';
import '../cubit/ads/ads_cubit.dart';
import '../widgets/image_ads_widget.dart';

class AdsPageParams {
  final String adsKey;

  AdsPageParams({
    required this.adsKey,
  });
}

class AdsPage extends StatefulWidget {
  final AdsPageParams? params;

  const AdsPage({
    super.key,
    required this.params,
  });

  @override
  State<AdsPage> createState() => _AdsPageState();
}

class _AdsPageState extends State<AdsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AdsCubit, AdsState>(
        builder: (context, state) {
          if (state is AdsLoaded) {
            final listAds = state.ads;
            final ads = listAds.firstWhereIndexedOrNull(
              (index, element) {
                return element.location == widget.params?.adsKey;
              },
            );
            String? imageUrl = ads?.url;
            String? redirectUrl = ads?.redirectUrl;

            if (imageUrl != null && imageUrl.isNotEmpty) {
              return Stack(
                children: [
                  ImageAdsWidget(
                    url: imageUrl,
                    redirectUrl: redirectUrl,
                  ),
                  // label iklan wajib (kebijakan Google Play)
                  Positioned(
                    top: 5,
                    left: 10,
                    child: SafeArea(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.55),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          context.locale.sponsored,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 5,
                    right: 10,
                    child: SafeArea(
                      child: IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                        ),
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                            Colors.black.withOpacity(0.5),
                          ),
                        ),
                        onPressed: _onClose,
                      ),
                    ),
                  ),
                ],
              );
            }
          }

          // if nothing show ads, close this page
          SchedulerBinding.instance.addPostFrameCallback((_) {
            context.pop();
          });

          return const SizedBox.shrink();
        },
      ),
    );
  }

  void _onClose() {
    context.pop(true);
  }
}
