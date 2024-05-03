import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/locale/presentation/cubit/locale/locale_cubit.dart';
import '../../extensions/locale_parsing.dart';

class SwicthLanguageWidget extends StatelessWidget {
  const SwicthLanguageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (context, state) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              SupportLocale.en.locale.languageCode,
              style: TextStyle(
                color: state.locale == SupportLocale.en.locale
                    ? Colors.blue
                    : Colors.grey,
              ),
            ),
            const SizedBox(
              width: 5,
            ),
            CupertinoSwitch(
              value: state.locale == SupportLocale.id.locale,
              onChanged: (value) {
                BlocProvider.of<LocaleCubit>(context).changeLocale(
                  supportLocale: value ? SupportLocale.id : SupportLocale.en,
                );
              },
            ),
            const SizedBox(
              width: 5,
            ),
            Text(
              SupportLocale.id.locale.languageCode,
              style: TextStyle(
                color: state.locale == SupportLocale.id.locale
                    ? Colors.blue
                    : Colors.grey,
              ),
            ),
          ],
        );
      },
    );
  }
}
