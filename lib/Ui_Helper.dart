import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class mColors {
  static const blue = Color(0xff143c3c);
  static const lightBlue = Color(0xffdeeaea);
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xff121111);
  static const orange = Color(0xffffb000);
  static const grey = Colors.grey;
}

const mobileWidth = 600;

// ======== heading ==============
Widget Heading({
  required String mSub_Heading,
  double mFontSize = 20,
  Color mColor = mColors.black,
  mFontWeight = FontWeight.w900,
  TextAlign textAlign = TextAlign.start,
  int? maxLines,
}) {
  return RichText(
    maxLines: maxLines ?? null,
    overflow: maxLines == null ? TextOverflow.clip : TextOverflow.ellipsis,
    textAlign: textAlign,
    text: TextSpan(text: mSub_Heading, style: TextStyle(fontSize: mFontSize.sp, color: mColor, fontWeight: mFontWeight, fontFamily: "Roboto")),
  );
}

// ======== Sub_heading ==============
Widget Sub_heading({
  required String mSub_Heading,
  double mFontSize = 17,
  Color mColor = mColors.black,
  mFontWeight = FontWeight.w600,
  TextAlign textAlign = TextAlign.start,
  int? maxLines,
}) {
  return RichText(
    maxLines: maxLines ?? null,
    overflow: maxLines == null ? TextOverflow.clip : TextOverflow.ellipsis,
    textAlign: textAlign,
    text: TextSpan(text: mSub_Heading, style: TextStyle(fontSize: mFontSize.sp, color: mColor, fontWeight: mFontWeight, fontFamily: "Roboto")),
  );
}

// ======== Paragraph ==============
Widget Paragraph({
  required String mParagraph,
  double mFontSize = 17,
  Color mColor = mColors.black,
  mFontWeight = FontWeight.w500,
  int? mMaxLine,
  TextAlign? textAlign,
  TextOverflow? mOverFlow,
  TextDecoration? decoration,
}) {
  return RichText(
    overflow: mOverFlow ?? TextOverflow.clip,
    textAlign: textAlign ?? TextAlign.start,
    maxLines: mMaxLine,
    text: TextSpan(
      text: mParagraph,
      style: TextStyle(fontSize: mFontSize.sp, color: mColor, fontWeight: mFontWeight, decoration: decoration, fontFamily: "Roboto"),
    ),
  );
}

// ------------------------------------ //
//       Height and Width  //
// ------------------------------------ //
Widget heightSpacer({double mHeight = 10.0}) {
  return SizedBox(height: mHeight);
}

Widget widthSpacer({double mWidth = 10.0}) {
  return SizedBox(width: mWidth);
}

// ============= TextFiled InputDecoration ===============
InputDecoration mInputDecoration({
  required String? mHintText,
  Widget? mPrefixIcon,
  Widget? mSuffixIcon,
  Color? borderColor,
  double? borderRadius,
  EdgeInsetsGeometry? mContentPadding,
  bool? mIsDense,
}) {
  return InputDecoration(
    hintStyle: TextStyle(color: Colors.grey.shade300, fontSize: 14.sp),
    contentPadding: mContentPadding,
    prefixIconColor: Colors.grey.shade800,
    suffixIconColor: Colors.grey.shade500,
    label: Paragraph(mParagraph: "${mHintText}", mColor: Colors.grey.shade700, mFontSize: 16),
    isDense: mIsDense,
    filled: true,
    fillColor: mColors.white,
    prefixIcon: mPrefixIcon,
    suffixIcon: mSuffixIcon,
    counterText: "",
    border: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? Colors.blue.shade400),
      borderRadius: BorderRadius.circular(borderRadius ?? 5.r),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? Colors.blue.shade400),
      borderRadius: BorderRadius.circular(borderRadius ?? 5.r),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? Colors.blue.shade400, width: 1.5),
      borderRadius: BorderRadius.circular(borderRadius ?? 5.r),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red.shade400),
      borderRadius: BorderRadius.circular(borderRadius ?? 5.r),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red.shade400),
      borderRadius: BorderRadius.circular(borderRadius ?? 5.r),
    ),
  );
}

// ------------------------------------ //
//   InputDecoration Selection  //
// ------------------------------------ //
OutlineInputBorder mGetBorder({double radius = 10, Color borderColor = Colors.grey, double borderWidth = 1}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(radius),
    borderSide: BorderSide(color: borderColor, width: borderWidth),
  );
}


// =========== Details Btn ==============
Widget Custom_Details_Btn({
  double? mWidth,
  double? mTopMargin,
  required String mTitle,
  double? mHeight,
  Color? mBgColor,
  Color mColorBorder = const Color(0xFF000000),
  double? mAllPadding,
  Function()? onPressed,
  double? mFontSize,
  Widget? mIcon,
  Color? mFontColor,
  double? mBorderRadius,
}) {
  return InkWell(
    splashColor: Colors.transparent,
    onTap: onPressed,
    child: Container(
      margin: EdgeInsets.only(top: mTopMargin ?? 20.r),
      width: mWidth ?? 300.w,
      height: mHeight ?? 45.h,
      padding: EdgeInsets.all(mAllPadding ?? 10.r),
      decoration: BoxDecoration(
        color: mBgColor ?? mColors.blue,
        borderRadius: BorderRadius.circular(mBorderRadius ?? 8.r),
        border: Border.all(color: mColorBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          mIcon ?? Container(),
          mIcon == null ? Container() : widthSpacer(),
          Center(child: Sub_heading(mSub_Heading: "${mTitle}", mColor: mFontColor ?? mColors.white, mFontSize: mFontSize ?? 16)),
        ],
      ),
    ),
  );
}
