import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../service_locator.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../cubit/checking_product/checking_product_cubit.dart';

class CheckingProductWidget extends StatelessWidget {
  final String barcode;

  const CheckingProductWidget({
    super.key,
    required this.barcode,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CheckingProductCubit>(),
      child: _Body(
        barcode: barcode,
      ),
    );
  }
}

class _Body extends StatefulWidget {
  final String barcode;

  const _Body({
    required this.barcode,
  });

  @override
  State<_Body> createState() => __BodyState();
}

class __BodyState extends State<_Body> {
  @override
  void initState() {
    super.initState();

    // check available product in database
    _onCheckingProduct();
  }

  Future<void> _onCheckingProduct() async {
    await BlocProvider.of<CheckingProductCubit>(context).onCheckingProduct(
      widget.barcode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: context.height * 0.92,
      child: Scaffold(
        appBar: AppBarWidget.withCloseButton(
          title: 'Checking Product',
          context: context,
          backgroundColor: Colors.red,
          iconColor: Colors.black,
          titleColor: Colors.black,
        ),
        body: BlocBuilder<CheckingProductCubit, CheckingProductState>(
          builder: (context, state) {
            return Column(
              children: [
                if (state is CheckingProductLoaded) ...[
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(widget.barcode),
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else if (state is CheckingProductError) ...[
                  Expanded(
                    child: Center(
                      child: Text(
                        state.error.toString(),
                      ),
                    ),
                  ),
                ] else ...[
                  const LinearProgressIndicator(),
                ]
              ],
            );
          },
        ),
      ),
    );
  }
}
