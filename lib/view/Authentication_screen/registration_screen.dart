import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/config/screen_config.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/controller/Authentication_controller/authentication_controller.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';
import 'package:wisenquire/utils/constants/image_constants.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordcontroller =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.getInstance().init(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) => context.go("/login"),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        top: 10 + ScreenUtil().statusBarHeightPx),
                    child: Center(
                      child: Image.asset(height: 200.h, ImageConstants.Logo),
                    ),
                  ),
                  Text(
                    " Almost There! Just Some Info.",
                    style: apptextstyle.Boldstyle(fontSize: 15.ssp),
                  ),
                  SizedBox(height: 10.h),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 15),
                          label: Text(
                            "Name",
                            style: apptextstyle.lightstyle(fontSize: 14.ssp),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Name is required';
                          } else if (value.trim().length < 3) {
                            return 'Name must be at least 3 characters';
                          } else if (!RegExp(r"^[a-zA-Z\s]+$")
                              .hasMatch(value.trim())) {
                            return 'Name can only contain letters and spaces';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15.h),
                      TextFormField(
                        controller: mobileController,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 3, horizontal: 15),
                          label: Text(
                            "Phone No",
                            style: apptextstyle.lightstyle(fontSize: 14.ssp),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Phone number is required';
                          } else if (!RegExp(r'^(\+91)?[6-9]\d{9}$')
                              .hasMatch(value.trim())) {
                            return 'Enter a valid Indian phone number';
                          } else if (!RegExp(r'^\d{10}$')
                              .hasMatch(value.trim())) {
                            return 'Enter a valid 10-digit phone number';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15.h),
                      TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 3, horizontal: 15),
                          label: Text(
                            "Company Email Address",
                            style: apptextstyle.lightstyle(fontSize: 14.ssp),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter an Company email address';
                          }
                          if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                            return 'Enter a valid email address';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15.h),
                      Consumer<AuthenticationController>(
                        builder: (context, passController, child) =>
                            TextFormField(
                                controller: passwordController,
                                obscureText: !passController.passwordVisibleRg,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 3, horizontal: 15),
                                  label: Text(
                                    "Password",
                                    style: apptextstyle.Italicstyle(
                                        fontSize: 14.ssp),
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: () =>
                                        passController.getsPasswordVisibility(),
                                    icon: Icon(
                                      passController.passwordVisibleRg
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
                                  if (!RegExp(r'^(?=.*[a-z])')
                                      .hasMatch(value)) {
                                    return 'Password must include a lowercase letter';
                                  }
                                  if (!RegExp(r'^(?=.*[A-Z])')
                                      .hasMatch(value)) {
                                    return 'Password must include an uppercase letter';
                                  }
                                  if (!RegExp(r'^(?=.*\d)').hasMatch(value)) {
                                    return 'Password must include a number';
                                  }
                                  if (!RegExp(r'^(?=.*[@$!%*?&])')
                                      .hasMatch(value)) {
                                    return 'Password must include a special character';
                                  }
                                  return null;
                                }),
                      ),
                      const SizedBox(height: 20),
                      Consumer<AuthenticationController>(
                        builder: (context, confirmpasscontroller, child) =>
                            TextFormField(
                          controller: confirmPasswordcontroller,
                          obscureText:
                              !confirmpasscontroller.confirmPasswordVisible,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 3, horizontal: 15),
                            label: Text(
                              "Confirm Password",
                              style: apptextstyle.Italicstyle(fontSize: 14.ssp),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () => confirmpasscontroller
                                  .getconfirmPasswordVisible(),
                              icon: Icon(
                                confirmpasscontroller.confirmPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a password';
                            }
                            if (value != passwordController.text) {
                              return 'Password do not match';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 50.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                            ColorConstants.primarycolor),
                        shape: WidgetStateProperty.all(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        )),
                        elevation: WidgetStateProperty.all(15),
                      ),
                      onPressed: () {
                        // if (_formKey.currentState?.validate() ?? false) {
                        //   context.go("/otpscreen");
                        // }
                        context.go("/otpscreen");
                      },
                      child: Text("Next",
                          style: apptextstyle.Regularstyle(
                              fontSize: 16.ssp,
                              color: ColorConstants.whitecolor)),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
