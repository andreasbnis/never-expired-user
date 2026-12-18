import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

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
import '../../../../shared/widgets/dialogs/warning_dialog_widget.dart';
import '../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../domain/usecases/sign_up_usecase.dart';
import '../widgets/auth_app_bar_widget.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameTextController = TextEditingController();
  final _emailTextController = TextEditingController();
  final _passwordTextController = TextEditingController();
  final _confirmPasswordTextController = TextEditingController();

  @override
  void dispose() {
    _nameTextController.dispose();
    _emailTextController.dispose();
    _passwordTextController.dispose();
    _confirmPasswordTextController.dispose();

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
                              onTap: _onSignIn,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.locale.signUp,
                                    style: TextStyleConfig.title,
                                  ),
                                  Text(
                                    context.locale.iHaveAnAccount,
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
                              controller: _nameTextController,
                              hintText: context.locale.namePlaceholder,
                              title: context.locale.name,
                              validator: (val) {
                                return _nameTextController.cannotEmpty(
                                  context: context,
                                );
                              },
                            ),
                            const SizedBox(
                              height: 10,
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
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            TextFormFieldWidget(
                              controller: _confirmPasswordTextController,
                              hintText:
                                  context.locale.confirmPasswordPlaceholder,
                              title: context.locale.confirmPassword,
                              keyboardType: TextInputType.visiblePassword,
                              validator: (val) {
                                return _confirmPasswordTextController
                                    .validateConfirmPassword(
                                  context: context,
                                  anotherPassword: _passwordTextController.text,
                                );
                              },
                              onEditingComplete: _onSignUp,
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                            InkWell(
                              onTap: _onPrivacyPolicy,
                              child: Center(
                                child: Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                            "${context.locale.bySigningUp},\n",
                                      ),
                                      TextSpan(
                                        text:
                                            "${context.locale.youAgreeToThe} ",
                                      ),
                                      TextSpan(
                                        text: "${context.locale.privacyPolicy}.",
                                        style: TextStyleConfig.link.copyWith(
                                          color: ColorConfig.blue,
                                          decorationColor: ColorConfig.blue,
                                        ),
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                  style: TextStyleConfig.description4.copyWith(
                                    color: ColorConfig.textGrey3,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            NormalTextButtonWidget(
                              text: context.locale.agreeAndSignUp,
                              width: context.width,
                              onTap: _onSignUp,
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

  /// Persetujuan saat mendaftar: buka Kebijakan Privasi resmi di situs.
  Future<void> _onPrivacyPolicy() async {
    final english = Localizations.localeOf(context).languageCode == 'en';
    await launchUrl(
      Uri.parse(english
          ? 'https://neverexpiredapp.com/en/privacy'
          : 'https://neverexpiredapp.com/privasi'),
      mode: LaunchMode.externalApplication,
    );
  }

  Future<void> _onSignUp() async {
    try {
      // Validate form
      if (!_formKey.currentState!.validate()) {
        return;
      }

      // close keyboard
      context.closeKeyboard;

      // show fullscreen loading
      context.showFullScreenLoading();

      // sign up
      await sl<SignUpUseCase>().call(
        SignUpParams(
          name: _nameTextController.text,
          email: _emailTextController.text,
          password: _passwordTextController.text,
        ),
      );

      // close  fullscreen loading
      context.hideFullScreenLoading;

      // show success dialog
      await context.showDialog(
        child: WarningDialogWidget(
          title: context.locale.signUpSuccess,
          description: context.locale.checkEmailConfirmation,
          onClose: () {
            Navigator.of(context).pop();
          },
        ),
      );

      // go to sign in
      _onSignIn();
    } catch (error) {
      // close  fullscreen loading
      context.hideFullScreenLoading;

      // show error dialog
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.signUpError,
          description: error.message,
          onClose: () {
            Navigator.of(context).pop();
          },
        ),
      );
    }
  }

  void _onSignIn() {
    context.goNamed(RouteConfig.signIn.name);
  }
}
