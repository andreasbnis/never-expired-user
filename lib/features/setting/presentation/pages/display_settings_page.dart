import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/locale_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../locale/presentation/cubit/locale/locale_cubit.dart';

class DisplaySettingsPage extends StatefulWidget {
  const DisplaySettingsPage({super.key});

  @override
  State<DisplaySettingsPage> createState() => _DisplaySettingsPageState();
}

class _DisplaySettingsPageState extends State<DisplaySettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.displaySettings,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.horizontalPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: SizeConfig.topPadding,
            ),
            Text(
              context.locale.language,
              style: TextStyleConfig.title7,
            ),
            const SizedBox(
              height: 15,
            ),
            BlocBuilder<LocaleCubit, LocaleState>(
              builder: (context, state) {
                return InkWell(
                  onTap: _onLocale,
                  child: Container(
                    color: Colors.white,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.locale.localLanguage,
                                style: TextStyleConfig.title2,
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                context.locale.showLocalLanguageBasedOn,
                                style: TextStyleConfig.description4.copyWith(
                                  color: ColorConfig.black3,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Row(
                          children: [
                            Text(
                              (state.locale?.languageCode ?? '').toUpperCase(),
                              style: TextStyleConfig.title2,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: ColorConfig.textGrey1,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
            SizedBox(
              height: SizeConfig.bottomPadding,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onLocale() async {
    await context.showDialog(
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, state) {
          return SizedBox(
            height: context.height * 0.4,
            child: Column(
              children: [
                AppBarWidget.bottomSheet(
                  title: context.locale.selectLanguage,
                  context: context,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        ListView.separated(
                          itemCount: SupportLocale.values.length,
                          padding: EdgeInsets.symmetric(
                            horizontal: SizeConfig.horizontalPadding,
                          ),
                          shrinkWrap: true,
                          primary: false,
                          physics: const NeverScrollableScrollPhysics(),
                          separatorBuilder: (context, index) {
                            return const SizedBox(
                              height: 10,
                            );
                          },
                          itemBuilder: (context, index) {
                            final locale = SupportLocale.values[index];
                            final activeLocale = state.locale;

                            final isSelected = activeLocale?.languageCode ==
                                locale.locale.languageCode;

                            return InkWell(
                              onTap: () => _onChangeLanguage(locale),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: isSelected ? ColorConfig.main : null,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: isSelected
                                        ? ColorConfig.main
                                        : ColorConfig.divider,
                                  ),
                                ),
                                child: Text(
                                  locale.language,
                                  style: TextStyleConfig.title2.copyWith(
                                    color: isSelected ? Colors.white : null,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          height: SizeConfig.bottomPadding,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _onChangeLanguage(SupportLocale locale) async {
    try {
      // show full screen loading
      context.showFullScreenLoading();

      await Future.wait([
        // change the locale
        BlocProvider.of<LocaleCubit>(context).changeLocale(
          supportLocale: locale,
        ),

        // add more loading
        Future.delayed(const Duration(seconds: 1)),
      ]);
    } catch (error) {
      // show error message
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.failed(
            context.locale.changeLanguage,
          ),
          description: error.message,
        ),
      );
    } finally {
      // hide full screen loading
      context.hideFullScreenLoading;
    }
  }
}
