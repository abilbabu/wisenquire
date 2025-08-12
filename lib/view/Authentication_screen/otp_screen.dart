import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:go_router/go_router.dart';
import 'package:wisenquire/config/screen_config.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';
import 'package:wisenquire/utils/constants/image_constants.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String _enteredOtp = "";

  @override
  Widget build(BuildContext context) {
    ScreenUtil.getInstance().init(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) => context.go("/register"),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      EdgeInsets.only(top: 10 + ScreenUtil().statusBarHeightPx),
                  child: Center(
                    child: Image.asset(
                      ImageConstants.Logo,
                      height: 200.h,
                    ),
                  ),
                ),
                Text(
                  " Enter Verification Code.",
                  style: apptextstyle.Boldstyle(fontSize: 20.ssp),
                ),
                SizedBox(height: 10.h),
                Text(
                  "  We’ve sent a code to your email. Please check it!",
                  style: apptextstyle.lightstyle(
                      fontSize: 15.sp, color: ColorConstants.lightBlack),
                ),
                SizedBox(height: 20.h),
                // otp
                OtpTextField(
                  numberOfFields: 4,
                  borderColor: ColorConstants.blackcolor,
                  focusedBorderColor: ColorConstants.primarycolor,
                  showFieldAsBox: true,
                  onCodeChanged: (String code) {
                    _enteredOtp = code;
                  },
                  onSubmit: (String verificationCode) {
                    _enteredOtp = verificationCode;
                  },
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "  Didn’t receive the code?",
                      style: apptextstyle.Mediumstyle(fontSize: 14.ssp),
                    ),
                    TextButton(
                      onPressed: () {
                        // resend it handle method
                      },
                      child: Text(
                        "Resend it.",
                        style: apptextstyle.Italicstyle(
                            fontSize: 16.ssp,
                            color: ColorConstants.buttontextcolor),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      elevation: WidgetStateProperty.all(15),
                    ),
                    onPressed: () {
                      if (_enteredOtp == '1234') {
                        context.go("/companyscreen");
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: const Duration(seconds: 1),
                            content: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.warning,
                                  size: 20.h,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  " Invalid OTP Provided",
                                  style: apptextstyle.Regularstyle(
                                    fontSize: 16.ssp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    },
                    child: Text(
                      "Next",
                      style: apptextstyle.Regularstyle(
                          fontSize: 16.ssp, color: ColorConstants.whitecolor),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
