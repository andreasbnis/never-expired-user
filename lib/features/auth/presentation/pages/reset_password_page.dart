import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../service_locator.dart';
import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/router_parsing.dart';
import '../../../../shared/extensions/validator_parsing.dart';
import '../../../../shared/widgets/box_shadow/box_shadows.dart';
import '../../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../../shared/widgets/dialogs/warning_dialog_widget.dart';
import '../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../widgets/auth_app_bar_widget.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailTextController = TextEditingController();

  @override
  void dispose() {
    _emailTextController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          onTap: () => context.closeKeyboard,
          child: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: ColorConfig.primaryGradient,
                ),
              ),
              SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.horizontalPadding,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadows.defaultShadow,
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            const AuthAppBarWidget(),
                            const SizedBox(
                              height: 20,
                            ),
                            Text(
                              context.locale.resetPassword,
                              style: TextStyleConfig.title,
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            TextFormFieldWidget(
                              controller: _emailTextController,
                              hintText: context.locale.emailPlaceholder,
                              title: context.locale.email,
                              keyboardType: TextInputType.emailAddress,
                              validator: (val) {
                                return _emailTextController.validateEmail(
                                  context: context,
                                );
                              },
                              onEditingComplete: _onResetPassword,
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                            NormalTextButtonWidget(
                              text: context.locale.sendResetPasswordEmail,
                              width: context.width,
                              onTap: _onResetPassword,
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            InkWell(
                              onTap: _onPrivacyPolicy,
                              child: Text(
                                "Privacy Policy",
                                style: TextStyleConfig.link.copyWith(
                                  color: ColorConfig.textGrey1,
                                  decorationColor: ColorConfig.textGrey1,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 26,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onPrivacyPolicy() {
    context.goNamed(RouteConfig.privacyPolicySignIn.name);
  }

  Future<void> _onResetPassword() async {
    try {
      // Validate form
      if (!_formKey.currentState!.validate()) {
        return;
      }

      // close keyboard
      context.closeKeyboard;

      // show fullscreen loading
      context.showFullScreenLoading();

      // reset password
      await sl<ResetPasswordUseCase>().call(
        ResetPasswordParams(
          email: _emailTextController.text,
        ),
      );

      // close fullscreen loading
      context.hideFullScreenLoading;

      // show success dialog
      await context.showDialog(
        child: WarningDialogWidget(
          title: context.locale.resetPasswordLinkSentSuccess,
          description: context.locale.checkEmailConfirmation,
          onClose: () {
            Navigator.of(context).pop();
          },
        ),
      );

      // go to sign in page
      context.goNamed(RouteConfig.signIn.name);
    } catch (error) {
      // close  fullscreen loading
      context.hideFullScreenLoading;

      // show error dialog
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.resetPasswordLinkSentError,
          description: error.message,
          onClose: () {
            Navigator.of(context).pop();
          },
        ),
      );
    }
  }
}
