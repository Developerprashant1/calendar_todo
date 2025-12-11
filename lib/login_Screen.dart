import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calendar_todo/Ui_Helper.dart';
import 'package:calendar_todo/home_Screen.dart';
import 'package:calendar_todo/signUp_Screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isShowPassword = true;

  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();

  Future<bool> checkLogin(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    String? savedEmail = prefs.getString("user_email");
    String? savedPass = prefs.getString("user_password");

    return (savedEmail != null && savedPass != null && savedEmail == email && savedPass == password);
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _onLoginPressed() async {
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;

    if (email.isEmpty || pass.isEmpty) {
      _showSnack("Please fill email & password");
      return;
    }

    bool ok = await checkLogin(email, pass);

    if (ok) {

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLoggedIn", true);

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home_Screen()));
    } else {
      _showSnack("Wrong Email or Password");
    }
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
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
                  child: Paragraph(mParagraph: "Calendar To Do List Mobile App Design", mColor: Colors.white70),
                ),

                Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    Container(height: MediaQuery.sizeOf(context).height - 160.h),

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
                              Heading(mSub_Heading: "Login", mFontSize: 25, mFontWeight: FontWeight.w800, mColor: mColors.blue),

                              heightSpacer(mHeight: 30),

                              TextFormField(
                                controller: _emailCtrl,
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
                                controller: _passCtrl,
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
                                    child:
                                        _isShowPassword == true ? Icon(Icons.visibility_off) : Icon(Icons.remove_red_eye_outlined),
                                  ),
                                  borderRadius: 30.r,
                                  mContentPadding: EdgeInsets.symmetric(vertical: 22.r, horizontal: 22.r),
                                ),
                              ),

                              heightSpacer(mHeight: 20),
                              Container(
                                width: double.infinity,
                                child: InkWell(
                                  onTap: () {},
                                  child: Paragraph(
                                    mParagraph: "Forget Password?",
                                    textAlign: TextAlign.right,
                                    mColor: Colors.blue.shade500,
                                  ),
                                ),
                              ),

                              heightSpacer(mHeight: 30),
                              Custom_Details_Btn(
                                mFontSize: 20,
                                mTitle: "Login",
                                mWidth: double.infinity,
                                mHeight: 65.h,
                                mBorderRadius: 35.r,
                                onPressed: _onLoginPressed,
                              ),

                              heightSpacer(mHeight: 22),
                              Container(
                                width: double.infinity,
                                child: Wrap(
                                  alignment: WrapAlignment.center,
                                  children: [
                                    Paragraph(mParagraph: "Already have an account? "),
                                    InkWell(
                                      child: Paragraph(mParagraph: "Sign In", mColor: Colors.lightBlue, mFontSize: 18),
                                      onTap: () {
                                        Navigator.push(context, MaterialPageRoute(builder: (context) => SignupScreen()));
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
