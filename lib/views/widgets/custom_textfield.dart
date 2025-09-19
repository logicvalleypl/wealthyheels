import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../utils/colors.dart';

class CustomTextField extends StatefulWidget {
  final String name;
  final double? width;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isPassword;

  const CustomTextField({
    Key? key,
    required this.name,
    required this.controller,
    this.width,
    this.validator,
    this.isPassword = false,
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: widget.controller,
            validator: widget.validator,
            obscureText: widget.isPassword ? _obscureText : false,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.borderColor, // Text color
            ),
            decoration: InputDecoration(
              hintText: widget.name,
              hintStyle: TextStyle(
                fontSize: 14.sp,
                color: AppColors.lilacColor, // Hint text color
              ),
              filled: true,
              fillColor: AppColors.white, // Background color
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 14.h,
              ),

              // ✅ Not Focused
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColors.lilacColor),
              ),

              // ✅ Focused
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColors.pinkColor),
              ),

              // ✅ Error
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColors.pinkColor),
              ),

              // ✅ Focused with Error
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppColors.pinkColor),
              ),

              errorStyle: TextStyle(
                fontSize: 12.sp,
                color: AppColors.pinkColor,
              ),

              // ✅ Password Toggle
              suffixIcon:
                  widget.isPassword
                      ? IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureText = !_obscureText;
                          });
                        },
                      )
                      : null,
            ),
          ),
        ],
      ),
    );
  }
}
