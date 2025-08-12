import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:wisenquire/config/screen_config.dart';
import 'package:wisenquire/config/size_extension.dart';
import 'package:wisenquire/controller/Authentication_controller/authentication_controller.dart';
import 'package:wisenquire/utils/constants/app_text_style.dart';
import 'package:wisenquire/utils/constants/color_constants.dart';
import 'package:wisenquire/utils/constants/image_constants.dart';

class CompanyinfoScreen extends StatefulWidget {
  const CompanyinfoScreen({super.key});

  @override
  State<CompanyinfoScreen> createState() => _CompanyinfoScreenState();
}

final List<String> countries = ['India', 'USA', 'UK'];
final List<String> industrys = ['Food', 'Automobiles', 'Media'];

class _CompanyinfoScreenState extends State<CompanyinfoScreen> {
  TextEditingController companynamecontroller = TextEditingController();
  TextEditingController companyaddresscontroller = TextEditingController();
  TextEditingController companywebsitecontroller = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.getInstance().init(context);

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) => context.go("/otpscreen"),
      child: Scaffold(
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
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
                    " Let’s Get to Know Your Company.",
                    style: apptextstyle.Boldstyle(fontSize: 15.ssp),
                  ),
                  SizedBox(height: 20.h),
                  _buildcompanynamefield(),
                  SizedBox(height: 15.h),
                  _buildcountryfield(),
                  SizedBox(height: 15.h),
                  _buildcompanyaddress(),
                  SizedBox(height: 15.h),
                  _buildcompanywebsitefield(),
                  SizedBox(height: 15.h),
                  _buildIndustryfield(),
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
                        //   context.go("/bottomscreen");
                        // }
                        context.go('/home'); //
                      },
                      child: Text("Next",
                          style: apptextstyle.Regularstyle(
                              fontSize: 16.ssp,
                              color: ColorConstants.whitecolor)),
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIndustryfield() {
    return Consumer<AuthenticationController>(
      builder: (context, industrycontroller, child) => ButtonTheme(
        alignedDropdown: true,
        child: Theme(
          data: Theme.of(context).copyWith(
            canvasColor: ColorConstants.lightcolor, // Dropdown background
          ),
          child: DropdownButtonFormField<String>(
            value: industrycontroller.selectindustry,
            decoration: InputDecoration(
              label: Text(" Choose Your Business Sector",
                  style: apptextstyle.lightstyle(fontSize: 14.ssp)),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
            ),
            items: industrys.map((industry) {
              return DropdownMenuItem(
                  value: industry,
                  child: Text(
                    industry,
                    style: apptextstyle.Italicstyle(fontSize: 14.ssp),
                  ));
            }).toList(),
            onChanged: (value) {
              context.read<AuthenticationController>().setIndustry(value);
            },
            validator: (value) => value == null ? 'Industry is required' : null,
          ),
        ),
      ),
    );
  }

  Widget _buildcompanywebsitefield() {
    return TextFormField(
      controller: companywebsitecontroller,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
        label: Text(
          "Company Website",
          style: apptextstyle.lightstyle(fontSize: 14.ssp),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Company website is required';
        }
        final trimmedValue = value.trim();
        const urlPattern =
            r'^(https?:\/\/)?(www\.)?([a-zA-Z0-9-]+\.)+[a-zA-Z]{2,}(\/\S*)?$';
        final regex = RegExp(urlPattern);
        if (!regex.hasMatch(trimmedValue)) {
          return 'Enter a valid website URL (e.g., https://example.com)';
        }
        return null;
      },
    );
  }

  Widget _buildcompanyaddress() {
    return TextFormField(
      controller: companynamecontroller,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
        label: Text(
          "Company Address",
          style: apptextstyle.lightstyle(fontSize: 14.ssp),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Company Address is required';
        } else if (value.trim().length < 5) {
          return 'Company Address must be at least 5 characters';
        }
        return null;
      },
    );
  }

  Widget _buildcountryfield() {
    return Consumer<AuthenticationController>(
      builder: (context, value, child) => DropdownButtonHideUnderline(
        child: ButtonTheme(
          alignedDropdown: true,
          child: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: ColorConstants.lightcolor, // Dropdown background
            ),
            child: DropdownButtonFormField<String>(
              value: value.selectedCountry,
              decoration: InputDecoration(
                label: Text("Country",
                    style: apptextstyle.lightstyle(fontSize: 14.ssp)),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
              ),
              items: countries.map((country) {
                return DropdownMenuItem(
                  value: country,
                  child: Text(
                    country,
                    style: apptextstyle.Italicstyle(fontSize: 14.ssp),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                context.read<AuthenticationController>().setCountry(value);
              },
              validator: (value) =>
                  value == null ? 'Country is required' : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildcompanynamefield() {
    return TextFormField(
      controller: companynamecontroller,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
        label: Text(
          "Company Name",
          style: apptextstyle.lightstyle(fontSize: 14.ssp),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Company Name is required';
        } else if (value.trim().length < 3) {
          return 'Company Name must be at least 3 characters';
        }
        return null;
      },
    );
  }
}
