import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/config/screen_config.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/controller/Authentication_controller/authentication_controller.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';
import 'package:wisenquire/utils/constants/image_constants.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.getInstance().init(context);

    return Scaffold(
      // backgroundColor:
      //     Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding:
                      EdgeInsets.only(top: 10 + ScreenUtil().statusBarHeightPx),
                  child: Center(
                    child: Image.asset(height: 200.h, ImageConstants.Logo),
                  ),
                ),
                SizedBox(height: 20.h),
                Text(
                  " Hey there! Ready to dive back in? Please log in.",
                  style: apptextstyle.Italicstyle(fontSize: 15.ssp),
                ),
                SizedBox(height: 20.h),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
                    label: Text(
                      "Email Address",
                      style: apptextstyle.lightstyle(fontSize: 14.ssp),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter an email';
                    }
                    if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20.h),
                Consumer<AuthenticationController>(
                  builder: (context, passcontroller, child) => TextFormField(
                      controller: passwordController,
                      obscureText: !passcontroller.passwordVisible,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 3, horizontal: 15),
                        label: Text(
                          "Password",
                          style: apptextstyle.Italicstyle(fontSize: 14.ssp),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () => passcontroller
                              .getPasswordVisibility(), // click the password Visiblety
                          icon: Icon(
                            passcontroller.passwordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        if (!RegExp(r'^(?=.*[a-z])').hasMatch(value)) {
                          return 'Password must include a lowercase letter';
                        }
                        if (!RegExp(r'^(?=.*[A-Z])').hasMatch(value)) {
                          return 'Password must include an uppercase letter';
                        }
                        if (!RegExp(r'^(?=.*\d)').hasMatch(value)) {
                          return 'Password must include a number';
                        }
                        if (!RegExp(r'^(?=.*[@$!%*?&])').hasMatch(value)) {
                          return 'Password must include a special character';
                        }
                        return null;
                      }),
                ),
                SizedBox(height: 10.h),
                Text(
                  "  Forgot Password?",
                  style: apptextstyle.Italicstyle(
                      fontSize: 15.ssp, color: ColorConstants.primarycolor),
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      )),
                      elevation: WidgetStateProperty.all(15),
                    ),
                    onPressed: () {
                      // if (_formKey.currentState?.validate() ?? false) {
                      //   context.go("/bottomscreen");
                      // }
                      context.go('/home');
                    },
                    child: Text("Login",
                        style: apptextstyle.Regularstyle(
                            fontSize: 16.ssp,
                            color: ColorConstants.whitecolor)),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Center(
                  child: Text(
                    "OR",
                    style: apptextstyle.Mediumstyle(fontSize: 14.sp),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                _buildauthloginsection(
                    context), // google,facebook,apple authentication
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: apptextstyle.Mediumstyle(fontSize: 14.ssp),
                    ),
                    TextButton(
                      onPressed: () {
                        context.go("/register");
                      },
                      child: Text(
                        "Register",
                        style: apptextstyle.Italicstyle(
                            fontSize: 16.ssp,
                            color: ColorConstants.buttontextcolor),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildauthloginsection(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: TextButton(
            style: ButtonStyle(
                elevation: WidgetStateProperty.all(15),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                )),
            onPressed: () {
              //
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  authimage.authgoogleLogo,
                  width: 20,
                  height: 20,
                ),
                const SizedBox(
                  width: 20,
                ),
                Center(
                  child: Text(
                    "Continue With Google",
                    style: apptextstyle.Italicstyle(fontSize: 15.ssp),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          width: double.infinity,
          child: TextButton(
            style: ButtonStyle(
                elevation: WidgetStateProperty.all(15),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                )),
            onPressed: () {
              //
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  authimage.authfacebookLogo,
                  width: 20,
                  height: 20,
                ),
                const SizedBox(
                  width: 20,
                ),
                Text("Continue With Facebook",
                    style: apptextstyle.Italicstyle(fontSize: 15.ssp)),
              ],
            ),
          ),
        ),
        SizedBox(height: 10.h),
        SizedBox(
          width: double.infinity,
          child: TextButton(
            style: ButtonStyle(
                elevation: WidgetStateProperty.all(15),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                )),
            onPressed: () {
              //
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  authimage.authappleLogo,
                  width: 20,
                  height: 20,
                ),
                const SizedBox(
                  width: 20,
                ),
                Text("Continue With Apple",
                    style: apptextstyle.Italicstyle(fontSize: 15.ssp)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
