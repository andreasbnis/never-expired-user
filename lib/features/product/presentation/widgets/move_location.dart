import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/toast_info.dart';
import '../../../../service_locator.dart';
import '../../../../shared/configs/toast_type_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../data/models/location_model.dart';
import '../../domain/repositories/product_repository.dart';
import '../cubit/my_products/my_products_cubit.dart';
import '../cubit/product_locations/product_locations_cubit.dart';

/// Pilih lokasi tujuan. [excludeId] tidak ditampilkan (lokasi asal).
Future<LocationModel?> pickLocation(
  BuildContext context, {
  String? excludeId,
}) {
  final state = BlocProvider.of<ProductLocationsCubit>(context).state;
  final locations = state is ProductLocationsLoaded
      ? state.locations.where((location) => location.id != excludeId).toList()
      : <LocationModel>[];

  return showModalBottomSheet<LocationModel>(
    context: context,
    builder: (context) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                context.locale.moveToLocation,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (locations.isEmpty)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(context.locale.noOtherLocation),
              ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: locations.map((location) {
                  return ListTile(
                    leading: const Icon(Icons.place_outlined),
                    title: Text(location.location ?? '-'),
                    onTap: () => Navigator.of(context).pop(location),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      );
    },
  );
}

/// Pindahkan batch (pilih lewat [batchIds] atau semua di [fromLocationId]).
/// Mengembalikan true bila ada yang dipindah.
Future<bool> moveToLocation(
  BuildContext context, {
  List<String>? batchIds,
  String? fromLocationId,
}) async {
  final target = await pickLocation(context, excludeId: fromLocationId);
  if (target == null || !context.mounted) {
    return false;
  }

  try {
    context.showFullScreenLoading();
    final moved = await sl<ProductRepository>().moveLocation(
      batchIds: batchIds,
      fromLocationId: fromLocationId,
      to: target,
    );
    if (!context.mounted) return moved > 0;
    context.hideFullScreenLoading;

    sl<ToastInfo>().showToast(
      type: ToastType.success,
      message: '${context.locale.movedToLocation} ${target.location} ($moved)',
    );
    BlocProvider.of<MyProductsCubit>(context).init();
    return moved > 0;
  } catch (error) {
    if (context.mounted) {
      context.hideFullScreenLoading;
    }
    sl<ToastInfo>().showToast(type: ToastType.error, message: error.message);
    return false;
  }
}
