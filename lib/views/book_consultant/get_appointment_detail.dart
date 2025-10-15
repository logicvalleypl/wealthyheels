import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import '../../model/session_model.dart';
import '../../utils/colors.dart';
import '../Widgets/CustomButton.dart';
import '../paypal_payment/PaypalPaymentScreen.dart';
import 'controller/session_proivider.dart';

class GetAppointmentDetailScreen extends StatelessWidget {
  final SessionDetail session;
  final DateTime selectedDate;

  const GetAppointmentDetailScreen({
    super.key,
    required this.session,
    required this.selectedDate,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              "Session Details",
              style: TextStyle(
                fontSize: 18.sp,
                color: AppColors.lilacColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16.w),
                    decoration: ShapeDecoration(
                      color: AppColors.lilacColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        side: BorderSide(
                          color: AppColors.goldColor,
                          width: 1.5,
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Title: ${session.sessionTitle?.toString() ?? 'No Title'}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          'Description: ${session.sessionDescription ?? 'No Description'}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          'Fee: \$${session.price?.toStringAsFixed(2) ?? '0.00'}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          'Time: ${session.startTime ?? ''}',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12.sp,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          'Date: ${session.date ?? ''}',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12.sp,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          'Type: ${session.sessionType ?? ''}',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CustomButton(
                        name: 'Pay Now',
                        onTap: () {
                          // if (session.sessionId != null) {
                          //   Navigator.push(
                          //     context,
                          //     MaterialPageRoute(
                          //       builder:
                          //           (context) => PaypalPaymentScreen(
                          //             imageUrl: '',
                          //             itemName:
                          //                 session.sessionTitle?.toString() ??
                          //                 'Appointment Session',
                          //             price:
                          //                 session.price?.toStringAsFixed(2) ??
                          //                 '0.00',
                          //             selectedTimes: [session.startTime ?? ''],
                          //           ),
                          //     ),
                          //   );
                          // } else {
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     const SnackBar(
                          //       content: Text("Invalid session ID"),
                          //     ),
                          //   );
                          // }
                        },
                        height: 46.h,
                        width: 114.w,
                      ),
                      SizedBox(width: 10.w),
                      Consumer<SessionProvider>(
                        builder: (context, val, child) {
                          return CustomButton(
                            name: 'Book',
                            onTap: () async {
                              if (session.sessionId != null) {
                                final startDate = DateFormat(
                                  'yyyy-MM-dd',
                                ).format(selectedDate);
                                final endDate = DateFormat('yyyy-MM-dd').format(
                                  selectedDate.add(const Duration(days: 1)),
                                );
                                await val.bookSessions(
                                  context: context,
                                  sessionIds: [session.sessionId!],
                                  startDate: startDate,
                                  endDate: endDate,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Invalid session ID"),
                                  ),
                                );
                              }
                            },
                            height: 46.h,
                            width: 114.w,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
