import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calendar_todo/Ui_Helper.dart';
import 'package:calendar_todo/login_Screen.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _isShowPassword = true;

  // controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _re_passController = TextEditingController();

  // simple save function
  Future<void> saveUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("user_email", email);
    await prefs.setString("user_password", password);
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _onSignUpPressed() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final pass = _passController.text;
    final pass2 = _re_passController.text;

    if (name.isEmpty || email.isEmpty || pass.isEmpty || pass2.isEmpty) {
      _showSnack("Please fill all fields");
      return;
    }

    if (pass != pass2) {
      _showSnack("Passwords do not match");
      return;
    }

    await saveUser(email, pass);
    _showSnack("Signup successful!");

    // navigate to Login (replace) after saving
    Future.delayed(const Duration(milliseconds: 400), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passController.dispose();
    _re_passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mColors.blue,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 30.r, right: 20.r, bottom: 0.r, left: 20.r),
                  child: Heading(mSub_Heading: "Welcome", mColor: mColors.white, mFontSize: 28, mFontWeight: FontWeight.w600),
                ),
                heightSpacer(mHeight: 7),
                Padding(
                  padding: EdgeInsets.only(top: 0.r, right: 20.r, bottom: 20.r, left: 20.r),
                  child: Paragraph(
                    mParagraph: "Calendar To Do List Mobile App Design",
                    mColor: Colors.white70,
                    mFontSize: 17,
                  ),
                ),

                Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    Container(
                      height: MediaQuery.sizeOf(context).height - 160.h,
                    ),

                    Positioned(
                      top: 131.h,
                      child: Container(
                        width: MediaQuery.sizeOf(context).width,
                        height: MediaQuery.sizeOf(context).height,
                        padding: EdgeInsets.only(top: 50.r, right: 30.r, bottom: 0.r, left: 30.r),
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(40.r), color: mColors.lightBlue),
                        child: Form(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Heading(mSub_Heading: "SignUp", mFontSize: 25, mFontWeight: FontWeight.w800, mColor: mColors.blue),

                              heightSpacer(mHeight: 25),

                              // Name
                              TextFormField(
                                controller: _nameController,
                                style: TextStyle(color: mColors.black, fontSize: 17.sp),
                                decoration: mInputDecoration(
                                  mHintText: "User Name",
                                  borderRadius: 30.r,
                                  mContentPadding: EdgeInsets.symmetric(vertical: 18.r, horizontal: 22.r),
                                ),
                              ),

                              heightSpacer(mHeight: 10),
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                style: TextStyle(color: mColors.black, fontSize: 17.sp),
                                decoration: mInputDecoration(
                                  mHintText: "Email Id",
                                  borderRadius: 30.r,
                                  mContentPadding: EdgeInsets.symmetric(vertical: 22.r, horizontal: 22.r),
                                ),
                              ),

                              heightSpacer(mHeight: 10),
                              TextFormField(
                                controller: _passController,
                                keyboardType: TextInputType.visiblePassword,
                                style: TextStyle(color: mColors.black, fontSize: 17.sp),
                                obscureText: _isShowPassword,
                                decoration: mInputDecoration(
                                  mHintText: "Password",
                                  mSuffixIcon: InkWell(
                                    onTap: () {
                                      setState(() {
                                        _isShowPassword = !_isShowPassword;
                                      });
                                    },
                                    child: _isShowPassword == true ? Icon(Icons.visibility_off) : Icon(Icons.remove_red_eye_outlined),
                                  ),
                                  borderRadius: 30.r,
                                  mContentPadding: EdgeInsets.symmetric(vertical: 22.r, horizontal: 22.r),
                                ),
                              ),

                              heightSpacer(mHeight: 15),
                              TextFormField(
                                controller: _re_passController,
                                keyboardType: TextInputType.visiblePassword,
                                style: TextStyle(color: mColors.black, fontSize: 17.sp),
                                obscureText: _isShowPassword,
                                decoration: mInputDecoration(
                                  mHintText: "Again Password",
                                  mSuffixIcon: InkWell(
                                    onTap: () {
                                      setState(() {
                                        _isShowPassword = !_isShowPassword;
                                      });
                                    },
                                    child: _isShowPassword == true ? Icon(Icons.visibility_off) : Icon(Icons.remove_red_eye_outlined),
                                  ),
                                  borderRadius: 30.r,
                                  mContentPadding: EdgeInsets.symmetric(vertical: 22.r, horizontal: 22.r),
                                ),
                              ),

                              heightSpacer(mHeight: 30),
                              Custom_Details_Btn(
                                mFontSize: 20,
                                mTitle: "SignUp",
                                mWidth: double.infinity,
                                mHeight: 65.h,
                                mBorderRadius: 35.r,
                                onPressed: _onSignUpPressed,
                              ),

                              heightSpacer(mHeight: 20),
                              Container(
                                width: double.infinity,
                                child: Wrap(
                                  alignment: WrapAlignment.center,
                                  children: [
                                    Paragraph(mParagraph: "I have Already account? "),
                                    InkWell(
                                      child: Paragraph(mParagraph: "Login", mColor: Colors.lightBlue),
                                      onTap: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Positioned(top: 0.h, right: 0, child: Image.asset("assets/images/login_ic.png", width: 200.w)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
