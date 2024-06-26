import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../service_locator.dart';
import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/validator_parsing.dart';
import '../../../../shared/widgets/box_shadow/box_shadows.dart';
import '../../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../../ads/data/datasources/ads_key_config.dart';
import '../../../ads/presentation/pages/ads_page.dart';
import '../../domain/usecases/sign_in_use_case.dart';
import '../widgets/auth_app_bar_widget.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();

  final _emailTextController = TextEditingController();
  final _passwordTextController = TextEditingController();

  @override
  void dispose() {
    _emailTextController.dispose();
    _passwordTextController.dispose();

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
                            InkWell(
                              onTap: _onSignUp,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.locale.signIn,
                                    style: TextStyleConfig.title,
                                  ),
                                  Text(
                                    context.locale.iDontHaveAnAccount,
                                    style: TextStyleConfig.link.copyWith(
                                      color: ColorConfig.blue,
                                      decorationColor: ColorConfig.blue,
                                    ),
                                  ),
                                ],
                              ),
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
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            TextFormFieldWidget(
                              controller: _passwordTextController,
                              hintText: context.locale.passwordPlaceholder,
                              title: context.locale.password,
                              keyboardType: TextInputType.visiblePassword,
                              validator: (val) {
                                return _passwordTextController.validatePassword(
                                  context: context,
                                );
                              },
                              onEditingComplete: _onSignIn,
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                            NormalTextButtonWidget(
                              text: context.locale.signIn,
                              width: context.width,
                              onTap: _onSignIn,
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            InkWell(
                              onTap: _onResetPassword,
                              child: Center(
                                child: Text(
                                  context.locale.canNotSignIn,
                                  style: TextStyleConfig.link.copyWith(
                                    color: ColorConfig.textGrey3,
                                    decorationColor: ColorConfig.textGrey3,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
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

  Future<void> _onSignIn() async {
    try {
      // Validate form
      if (!_formKey.currentState!.validate()) {
        return;
      }

      // close keyboard
      context.closeKeyboard;

      // show fullscreen loading
      context.showFullScreenLoading();

      // sign in
      await sl<SignInUseCase>().call(
        SignInParams(
          email: _emailTextController.text,
          password: _passwordTextController.text,
        ),
      );

      _onSuccessSignIn();
    } catch (error) {
      // show error dialog
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.signInError,
          description: error.message,
          onClose: () {
            Navigator.of(context).pop();
          },
        ),
      );
    } finally {
      // close  fullscreen loading
      context.hideFullScreenLoading;
    }
  }

  Future<void> _onSuccessSignIn() async {
    // show ads
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AdsPage(
          params: AdsPageParams(
            adsKey: AdsKeyConfig.afterSignIn,
          ),
        ),
      ),
    );

    // go to main page
    context.goNamed(RouteConfig.main.name);
  }

  void _onSignUp() {
    context.goNamed(RouteConfig.signUp.name);
  }

  void _onResetPassword() {
    context.goNamed(RouteConfig.resetPassword.name);
  }
}
