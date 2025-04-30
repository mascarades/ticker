import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/di/locator.dart';
import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/core/router/app_router.gr.dart';
import 'package:custom_library/presentation/auth/bloc/auth/auth_bloc.dart';
import 'package:custom_library/presentation/auth/pages/welcome_page.dart';
import 'package:custom_library/presentation/auth/widgets/oauth_button.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:custom_library/presentation/widgets/buttons/custom_cta_button.dart';
import 'package:custom_library/presentation/widgets/buttons/custom_stroke_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late final AuthBloc _bloc;

  @override
  void initState() {
    super.initState();

    _bloc = locator<AuthBloc>();
  }

  void _onGetStartedTap() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => WelcomePage()));
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(
          child: Divider(
            thickness: 1.r,
            endIndent: 16.w,
            color: context.colors.mainTone600,
          ),
        ),
        Text(
          'or',
          style: context.textStyles.buttonM.copyWith(color: context.colors.mainTone600),
        ),
        Expanded(
          child: Divider(
            thickness: 1.r,
            indent: 16.w,
            color: context.colors.mainTone600,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OauthButton(
            onPressed: () {
              _bloc.add(const SignInWithGoogle());
            },
            backgroundColor: Color(0xFFCE0F26),
            iconAsset: Svgs.google,
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: OauthButton(
            onPressed: () {},
            backgroundColor: Color(0xFF3B5998),
            iconAsset: Svgs.facebook,
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: OauthButton(
            onPressed: () {},
            backgroundColor: context.colors.primaryContent,
            iconAsset: Svgs.google,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener(
      bloc: _bloc,
      listener: (context, state) {
        if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
            ),
          );
        } else if (state is AuthSuccess) {
          context.router.replace(const HomeRoute());
        }
      },
      child: Scaffold(
        backgroundColor: context.colors.primaryBg,
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          top: false,
          maintainBottomViewPadding: true,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Center(
                    child: SizedBox(
                      height: 150.r,
                      width: 150.r,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage(Images.timer),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  'Ticker',
                  style: context.textStyles.h1,
                ),
                Text(
                  'Get tick on what ever you want',
                  style: context.textStyles.bodyBoldM,
                ),
                SizedBox(
                  height: 36.h,
                ),
                CustomCtaButton.text(
                  text: 'GET STARTED',
                  onPressed: _onGetStartedTap,
                ),
                SizedBox(
                  height: 16.h,
                ),
                CustomStrokeButton(
                  onPressed: () {},
                  child: Text('LOG IN'),
                ),
                SizedBox(
                  height: 16.h,
                ),
                _buildDivider(),
                SizedBox(
                  height: 16.h,
                ),
                _buildBottomButtons(context),
                SizedBox(
                  height: 16.r,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
