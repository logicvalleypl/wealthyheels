// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/utils/colors.dart';
// import '../auth/change_password/change_password.dart';
// import '../book_consultant/controller/session_proivider.dart';
// import '../history/history_provider.dart';
// import 'controller/profile_provider.dart';
//
//
// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   _ProfileScreenState createState() => _ProfileScreenState();
// }
//
// class _ProfileScreenState extends State<ProfileScreen> {
//   bool _showPersonalInfo = false;
//   bool _showChangePassword = false; // Added toggle for Change Password
//   bool _showBookedSession = false;
//   bool _showHistory = false;
//   bool _isCanceling = false;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ProfileProvider>(context, listen: false).fetchProfileData();
//       Provider.of<SessionProvider>(context, listen: false).fetchBookedSessions();
//       Provider.of<HistoryProvider>(context, listen: false).fetchBookedSessions();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     const dummyUser = {
//       'First Name': 'John',
//       'Last Name': 'Doe',
//       'Email': 'abc@gmail.com',
//       'Password': '********',
//       'Age': '30',
//       'Gender': 'Male',
//       'Avatar': 'https://via.placeholder.com/150',
//     };
//
//     return ScreenUtilInit(
//       designSize: const Size(375, 812),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder: (BuildContext context, Widget? child) {
//         return Consumer<ProfileProvider>(
//           builder: (context, provider, child) {
//             final personalProfile = provider.personalProfile;
//             final isLoading = provider.isLoading;
//             final errorMessage = provider.errorMessage;
//
//             final user = personalProfile != null
//                 ? {
//               'First Name': personalProfile.firstName ?? 'Unknown',
//               'Last Name': personalProfile.lastName ?? 'Unknown',
//               'Email': personalProfile.email ?? 'Unknown',
//               'Password': '********',
//               'Age': personalProfile.dob != null
//                   ? '${DateTime.now().year - personalProfile.dob!.year}'
//                   : 'Unknown',
//               'Gender': personalProfile.gender ?? 'Unknown',
//               'Avatar': personalProfile.coachpic ?? dummyUser['Avatar']!,
//             }
//                 : dummyUser;
//
//             return Scaffold(
//               appBar: AppBar(
//                 leading: IconButton(
//                   onPressed: () {
//                     Get.back();
//                   },
//                   icon: const Icon(Icons.arrow_back_ios, color: AppColors.lilacColor,),
//                 ),
//                 backgroundColor: Colors.white,
//                 title:  Text("Profile", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.lilacColor),),
//                 centerTitle: true,
//               ),
//               backgroundColor: Colors.white,
//               body: SafeArea(
//                 child: Stack(
//                   children: [
//                     SingleChildScrollView(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           if (isLoading)
//                             const Center(child: CircularProgressIndicator())
//                           else if (errorMessage != null)
//                             Center(
//                               child: Text(
//                                 errorMessage,
//                                 style: TextStyle(color: AppColors.lilacColor, fontSize: 14.sp),
//                               ),
//                             )
//                           else
//                             Padding(
//                               padding: EdgeInsets.all(16.w),
//                               child: Column(
//                                 children: [
//                                   Container(
//                                     decoration: BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       border: Border.all(
//                                         color: AppColors.borderColor,
//                                         width: 2.w,
//                                       ),
//                                     ),
//                                     child: ClipOval(
//                                       child: Image.network(
//                                         user['Avatar']!,
//                                         width: 120.w,
//                                         height: 120.h,
//                                         fit: BoxFit.cover,
//                                         errorBuilder: (context, error, stackTrace) => Icon(
//                                           Icons.person,
//                                           size: 120.w,
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(height: 24.h),
//                                   _buildToggleOption(
//                                     label: 'Personal Info',
//                                     isVisible: _showPersonalInfo,
//                                     onTap: () => setState(() => _showPersonalInfo = !_showPersonalInfo),
//                                   ),
//                                   if (_showPersonalInfo) ...[
//                                     SizedBox(height: 16.h),
//                                     ...user.entries
//                                         .where((entry) => entry.key != 'Avatar')
//                                         .map(
//                                           (entry) => _buildProfileFieldRow(entry.key, entry.value),
//                                     )
//                                         .toList(),
//                                   ],
//                                   SizedBox(height: 16.h),
//                                   _buildToggleOption(
//                                     label: 'Change Password',
//                                     isVisible: _showChangePassword,
//                                     onTap: () => setState(() => _showChangePassword = !_showChangePassword),
//                                   ),
//                                   if (_showChangePassword) ...[
//                                     SizedBox(height: 16.h),
//                                     ChangePassword(),
//                                   ],
//                                   SizedBox(height: 16.h),
//                                   _buildToggleOption(
//                                     label: 'Booked Session',
//                                     isVisible: _showBookedSession,
//                                     onTap: () => setState(() => _showBookedSession = !_showBookedSession),
//                                   ),
//                                   if (_showBookedSession) ...[
//                                     SizedBox(height: 16.h),
//                                     Consumer<SessionProvider>(
//                                       builder: (context, sessionProvider, child) {
//                                         if (sessionProvider.successMessage != null) {
//                                           WidgetsBinding.instance.addPostFrameCallback((_) {
//                                             ScaffoldMessenger.of(context).showSnackBar(
//                                               SnackBar(
//                                                 content: Text(sessionProvider.successMessage!),
//                                                 backgroundColor: AppColors.lilacColor,
//                                                 duration: const Duration(seconds: 3),
//                                               ),
//                                             );
//                                             sessionProvider.clearMessages();
//                                           });
//                                         }
//                                         if (sessionProvider.isLoading && !_isCanceling) {
//                                           return const Center(child: CircularProgressIndicator());
//                                         }
//                                         if (sessionProvider.errorMessage != null &&
//                                             sessionProvider.bookedSessions == null) {
//                                           return Center(
//                                             child: Column(
//                                               mainAxisAlignment: MainAxisAlignment.center,
//                                               children: [
//                                                 Text(
//                                                   sessionProvider.errorMessage!,
//                                                   style: TextStyle(color: AppColors.lilacColor, fontSize: 14.sp),
//                                                 ),
//                                                 SizedBox(height: 10.h),
//                                                 ElevatedButton(
//                                                   onPressed: () => sessionProvider.fetchBookedSessions(),
//                                                   child: const Text('Retry'),
//                                                 ),
//                                               ],
//                                             ),
//                                           );
//                                         }
//                                         final activeSessions = sessionProvider
//                                             .bookedSessions?.data?.upcomingSessionDetails
//                                             ?.where((session) => session.status?.toLowerCase() != 'cancelled')
//                                             .toList() ??
//                                             [];
//                                         if (activeSessions.isEmpty) {
//                                           return Center(
//                                             child: Text(
//                                               'No bookings yet',
//                                               style: TextStyle(fontSize: 14.sp),
//                                             ),
//                                           );
//                                         }
//                                         return ListView.builder(
//                                           shrinkWrap: true,
//                                           physics: const NeverScrollableScrollPhysics(),
//                                           itemCount: activeSessions.length,
//                                           itemBuilder: (context, index) {
//                                             final session = activeSessions[index];
//                                             return Container(
//                                               margin: EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.h),
//                                               padding: EdgeInsets.all(16.w),
//                                               decoration: ShapeDecoration(
//                                                 color: AppColors.borderColor.withOpacity(0.4),
//                                                 shape: RoundedRectangleBorder(
//                                                   borderRadius: BorderRadius.circular(8.r),
//                                                 ),
//                                               ),
//                                               child: Row(
//                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                 children: [
//                                                   Expanded(
//                                                     child: Column(
//                                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                                       children: [
//                                                         Text(
//                                                           'Session at ${session.startTime?.toString() ?? 'N/A'}',
//                                                           style: TextStyle(
//                                                             color: Colors.black,
//                                                             fontSize: 14.sp,
//                                                             fontFamily: 'Inter',
//                                                             fontWeight: FontWeight.w500,
//                                                           ),
//                                                         ),
//                                                         SizedBox(height: 4.h),
//                                                         Text(
//                                                           'Status: ${session.status ?? 'booked'}',
//                                                           style: TextStyle(
//                                                             color: Colors.black.withOpacity(0.6),
//                                                             fontSize: 12.sp,
//                                                             fontFamily: 'Inter',
//                                                             fontWeight: FontWeight.w400,
//                                                           ),
//                                                         ),
//                                                         SizedBox(height: 4.h),
//                                                         Text(
//                                                           'Fee: \$${session.sessionPrice?.toStringAsFixed(2) ?? '0.00'}',
//                                                           style: TextStyle(
//                                                             color: Colors.black,
//                                                             fontSize: 12.sp,
//                                                             fontFamily: 'Inter',
//                                                             fontWeight: FontWeight.w400,
//                                                           ),
//                                                         ),
//                                                         Text(
//                                                           'Date: ${session.date ?? 'N/A'}',
//                                                           style: TextStyle(
//                                                             color: Colors.black,
//                                                             fontSize: 12.sp,
//                                                             fontFamily: 'Inter',
//                                                             fontWeight: FontWeight.w400,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                   ElevatedButton(
//                                                     onPressed: () async {
//                                                       final confirm = await showDialog<bool>(
//                                                         context: context,
//                                                         builder: (context) => AlertDialog(
//                                                           title: const Text("Confirm Cancellation"),
//                                                           content: const Text("Are you sure you want to cancel the appointment?"),
//                                                           actions: [
//                                                             TextButton(
//                                                               onPressed: () => Navigator.of(context).pop(false),
//                                                               child: const Text("No"),
//                                                             ),
//                                                             TextButton(
//                                                               onPressed: () => Navigator.of(context).pop(true),
//                                                               child: const Text("Yes"),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       );
//                                                       if (confirm == true) {
//                                                         setState(() {
//                                                           _isCanceling = true;
//                                                         });
//                                                         await Provider.of<SessionProvider>(context, listen: false)
//                                                             .cancelBooking(session.bookingId.toString());
//                                                         await Provider.of<HistoryProvider>(context, listen: false)
//                                                             .fetchBookedSessions();
//                                                         setState(() {
//                                                           _isCanceling = false;
//                                                         });
//                                                       }
//                                                     },
//                                                     style: ElevatedButton.styleFrom(
//                                                       backgroundColor: AppColors.lilacColor,
//                                                       foregroundColor: Colors.white,
//                                                       padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//                                                       textStyle: TextStyle(fontSize: 12.sp),
//                                                     ),
//                                                     child: const Text('Cancel'),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           },
//                                         );
//                                       },
//                                     ),
//                                   ],
//                                   SizedBox(height: 16.h),
//                                   _buildToggleOption(
//                                     label: 'History',
//                                     isVisible: _showHistory,
//                                     onTap: () => setState(() => _showHistory = !_showHistory),
//                                   ),
//                                   if (_showHistory) ...[
//                                     SizedBox(height: 16.h),
//                                     Consumer<HistoryProvider>(
//                                       builder: (context, sessionProvider, child) {
//                                         if (sessionProvider.successMessage != null) {
//                                           WidgetsBinding.instance.addPostFrameCallback((_) {
//                                             ScaffoldMessenger.of(context).showSnackBar(
//                                               SnackBar(
//                                                 content: Text(sessionProvider.successMessage!),
//                                                 backgroundColor: AppColors.lilacColor,
//                                                 duration: const Duration(seconds: 3),
//                                               ),
//                                             );
//                                             sessionProvider.clearMessages();
//                                           });
//                                         }
//                                         if (sessionProvider.isLoading && !_isCanceling) {
//                                           return const Center(child: CircularProgressIndicator());
//                                         }
//                                         if (sessionProvider.errorMessage != null &&
//                                             sessionProvider.bookedSessions == null) {
//                                           return Center(
//                                             child: Column(
//                                               mainAxisAlignment: MainAxisAlignment.center,
//                                               children: [
//                                                 Text(
//                                                   sessionProvider.errorMessage!,
//                                                   style: TextStyle(color: AppColors.lilacColor, fontSize: 14.sp),
//                                                 ),
//                                                 SizedBox(height: 10.h),
//                                                 ElevatedButton(
//                                                   onPressed: () => sessionProvider.fetchBookedSessions(),
//                                                   child: const Text('Retry'),
//                                                 ),
//                                               ],
//                                             ),
//                                           );
//                                         }
//                                         final allSessions = sessionProvider
//                                             .bookedSessions?.data?.upcomingSessionDetails
//                                             ?.toList() ??
//                                             [];
//                                         if (allSessions.isEmpty) {
//                                           return Center(
//                                             child: Text(
//                                               'No bookings yet',
//                                               style: TextStyle(fontSize: 14.sp),
//                                             ),
//                                           );
//                                         }
//                                         return ListView.builder(
//                                           shrinkWrap: true,
//                                           physics: const NeverScrollableScrollPhysics(),
//                                           itemCount: allSessions.length,
//                                           itemBuilder: (context, index) {
//                                             final session = allSessions[index];
//                                             return Container(
//                                               margin: EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.h),
//                                               padding: EdgeInsets.all(16.w),
//                                               decoration: ShapeDecoration(
//                                                 color: AppColors.borderColor.withOpacity(0.4),
//                                                 shape: RoundedRectangleBorder(
//                                                   borderRadius: BorderRadius.circular(8.r),
//                                                 ),
//                                               ),
//                                               child: Row(
//                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                 children: [
//                                                   Expanded(
//                                                     child: Column(
//                                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                                       children: [
//                                                         Text(
//                                                           'Session at ${session.startTime?.toString() ?? 'N/A'}',
//                                                           style: TextStyle(
//                                                             color: Colors.black,
//                                                             fontSize: 14.sp,
//                                                             fontFamily: 'Inter',
//                                                             fontWeight: FontWeight.w500,
//                                                           ),
//                                                         ),
//                                                         SizedBox(height: 4.h),
//                                                         Text(
//                                                           'Status: ${session.status ?? 'booked'}',
//                                                           style: TextStyle(
//                                                             color: Colors.black.withOpacity(0.6),
//                                                             fontSize: 12.sp,
//                                                             fontFamily: 'Inter',
//                                                             fontWeight: FontWeight.w400,
//                                                           ),
//                                                         ),
//                                                         SizedBox(height: 4.h),
//                                                         Text(
//                                                           'Fee: \$${session.sessionPrice?.toStringAsFixed(2) ?? '0.00'}',
//                                                           style: TextStyle(
//                                                             color: Colors.black,
//                                                             fontSize: 12.sp,
//                                                             fontFamily: 'Inter',
//                                                             fontWeight: FontWeight.w400,
//                                                           ),
//                                                         ),
//                                                         Text(
//                                                           'Date: ${session.date ?? 'N/A'}',
//                                                           style: TextStyle(
//                                                             color: Colors.black,
//                                                             fontSize: 12.sp,
//                                                             fontFamily: 'Inter',
//                                                             fontWeight: FontWeight.w400,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           },
//                                         );
//                                       },
//                                     ),
//                                   ],
//                                 ],
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),
//                     if (_isCanceling)
//                       Container(
//                         color: Colors.black.withOpacity(0.5),
//                         child: const Center(
//                           child: CircularProgressIndicator(),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
//
//   Widget _buildToggleOption({
//     required String label,
//     required bool isVisible,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
//         decoration: BoxDecoration(
//           border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w500,
//                 color: AppColors.lilacColor,
//               ),
//             ),
//             Icon(
//               isVisible ? Icons.arrow_drop_up : Icons.arrow_drop_down,
//               color: AppColors.lilacColor,
//               size: 24.sp,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildProfileFieldRow(String label, String value) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 12.h),
//       child: Padding(
//         padding: const EdgeInsets.only(left: 20),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Expanded(
//               flex: 4,
//               child: Text(
//                 "$label :",
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w500,
//                   color: AppColors.lilacColor
//                 ),
//               ),
//             ),
//             Expanded(
//               flex: 6,
//               child: Text(
//                 value,
//                 style: TextStyle(
//                   fontSize: 16.sp,
//                     color: AppColors.lilacColor
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/utils/colors.dart';
import '../auth/change_password/change_password.dart';
import '../book_consultant/controller/session_proivider.dart';
import '../history/history_provider.dart';
import '../paypal_payment/PaypalPaymentScreen.dart';
import 'controller/profile_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _showPersonalInfo = false;
  bool _showChangePassword = false;
  bool _showBookedSession = false;
  bool _showHistory = false;
  bool _isCanceling = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProfileProvider>(context, listen: false).fetchProfileData();
      Provider.of<SessionProvider>(
        context,
        listen: false,
      ).fetchBookedSessions();
      Provider.of<HistoryProvider>(
        context,
        listen: false,
      ).fetchBookedSessions();
    });
  }

  @override
  Widget build(BuildContext context) {
    const dummyUser = {
      'First Name': 'John',
      'Last Name': 'Doe',
      'Email': 'abc@gmail.com',
      'Password': '********',
      'Age': '30',
      'Gender': 'Male',
      'Avatar': 'https://via.placeholder.com/150',
    };

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (BuildContext context, Widget? child) {
        return Consumer<ProfileProvider>(
          builder: (context, provider, child) {
            final personalProfile = provider.personalProfile;
            final isLoading = provider.isLoading;
            final errorMessage = provider.errorMessage;

            final user =
                personalProfile != null
                    ? {
                      'First Name': personalProfile.firstName ?? 'Unknown',
                      'Last Name': personalProfile.lastName ?? 'Unknown',
                      'Email': personalProfile.email ?? 'Unknown',
                      'Password': '********',
                      'Age':
                          personalProfile.dob != null
                              ? '${DateTime.now().year - personalProfile.dob!.year}'
                              : 'Unknown',
                      'Gender': personalProfile.gender ?? 'Unknown',
                      'Avatar':
                          personalProfile.coachpic ?? dummyUser['Avatar']!,
                    }
                    : dummyUser;

            return Scaffold(
              appBar: AppBar(
                leading: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(
                    Icons.arrow_back_ios,
                    color: AppColors.lilacColor,
                  ),
                ),
                backgroundColor: Colors.white,
                title: Text(
                  "Profile",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.lilacColor,
                  ),
                ),
                centerTitle: true,
              ),
              backgroundColor: Colors.white,
              body: SafeArea(
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (isLoading)
                            const Center(child: CircularProgressIndicator())
                          else if (errorMessage != null)
                            Center(
                              child: Text(
                                errorMessage,
                                style: TextStyle(
                                  color: AppColors.lilacColor,
                                  fontSize: 14.sp,
                                ),
                              ),
                            )
                          else
                            Padding(
                              padding: EdgeInsets.all(16.w),
                              child: Column(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.borderColor,
                                        width: 2.w,
                                      ),
                                    ),
                                    child: ClipOval(
                                      child: Image.network(
                                        user['Avatar']!,
                                        width: 120.w,
                                        height: 120.h,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                Icon(
                                                  Icons.person,
                                                  size: 120.w,
                                                  color: Colors.grey,
                                                ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 24.h),
                                  _buildToggleOption(
                                    label: 'Personal Info',
                                    isVisible: _showPersonalInfo,
                                    onTap:
                                        () => setState(
                                          () =>
                                              _showPersonalInfo =
                                                  !_showPersonalInfo,
                                        ),
                                  ),
                                  if (_showPersonalInfo) ...[
                                    SizedBox(height: 16.h),
                                    ...user.entries
                                        .where((entry) => entry.key != 'Avatar')
                                        .map(
                                          (entry) => _buildProfileFieldRow(
                                            entry.key,
                                            entry.value,
                                          ),
                                        )
                                        .toList(),
                                  ],
                                  SizedBox(height: 16.h),
                                  _buildToggleOption(
                                    label: 'Change Password',
                                    isVisible: _showChangePassword,
                                    onTap:
                                        () => setState(
                                          () =>
                                              _showChangePassword =
                                                  !_showChangePassword,
                                        ),
                                  ),
                                  if (_showChangePassword) ...[
                                    SizedBox(height: 16.h),
                                    ChangePassword(),
                                  ],
                                  SizedBox(height: 16.h),
                                  _buildToggleOption(
                                    label: 'Booked Session',
                                    isVisible: _showBookedSession,
                                    onTap:
                                        () => setState(
                                          () =>
                                              _showBookedSession =
                                                  !_showBookedSession,
                                        ),
                                  ),
                                  if (_showBookedSession) ...[
                                    SizedBox(height: 16.h),
                                    Consumer<SessionProvider>(
                                      builder: (
                                        context,
                                        sessionProvider,
                                        child,
                                      ) {
                                        if (sessionProvider.successMessage !=
                                            null) {
                                          WidgetsBinding.instance
                                              .addPostFrameCallback((_) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      sessionProvider
                                                          .successMessage!,
                                                    ),
                                                    backgroundColor:
                                                        AppColors.lilacColor,
                                                    duration: const Duration(
                                                      seconds: 3,
                                                    ),
                                                  ),
                                                );
                                                sessionProvider.clearMessages();
                                              });
                                        }
                                        if (sessionProvider.isLoading &&
                                            !_isCanceling) {
                                          return const Center(
                                            child: CircularProgressIndicator(),
                                          );
                                        }
                                        if (sessionProvider.errorMessage !=
                                                null &&
                                            sessionProvider.bookedSessions ==
                                                null) {
                                          return Center(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  sessionProvider.errorMessage!,
                                                  style: TextStyle(
                                                    color: AppColors.lilacColor,
                                                    fontSize: 14.sp,
                                                  ),
                                                ),
                                                SizedBox(height: 10.h),
                                                ElevatedButton(
                                                  onPressed:
                                                      () =>
                                                          sessionProvider
                                                              .fetchBookedSessions(),
                                                  child: const Text('Retry'),
                                                ),
                                              ],
                                            ),
                                          );
                                        }
                                        final activeSessions =
                                            sessionProvider
                                                .bookedSessions
                                                ?.data
                                                ?.upcomingSessionDetails
                                                ?.where(
                                                  (session) =>
                                                      session.status
                                                          ?.toLowerCase() !=
                                                      'cancelled',
                                                )
                                                .toList() ??
                                            [];
                                        if (activeSessions.isEmpty) {
                                          return Center(
                                            child: Text(
                                              'No bookings yet',
                                              style: TextStyle(fontSize: 14.sp),
                                            ),
                                          );
                                        }
                                        return ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount: activeSessions.length,
                                          itemBuilder: (context, index) {
                                            final session =
                                                activeSessions[index];
                                            return Container(
                                              margin: EdgeInsets.symmetric(
                                                horizontal: 18.w,
                                                vertical: 5.h,
                                              ),
                                              padding: EdgeInsets.all(16.w),
                                              decoration: ShapeDecoration(
                                                color: AppColors.borderColor
                                                    .withOpacity(0.4),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        8.r,
                                                      ),
                                                ),
                                              ),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'Session at ${session.startTime?.toString() ?? 'N/A'}',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14.sp,
                                                            fontFamily: 'Inter',
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        SizedBox(height: 4.h),
                                                        Text(
                                                          'Status: ${session.status ?? 'booked'}',
                                                          style: TextStyle(
                                                            color: Colors.black
                                                                .withOpacity(
                                                                  0.6,
                                                                ),
                                                            fontSize: 12.sp,
                                                            fontFamily: 'Inter',
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                        SizedBox(height: 4.h),
                                                        Text(
                                                          'Fee: \$${session.sessionPrice?.toStringAsFixed(2) ?? '0.00'}',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 12.sp,
                                                            fontFamily: 'Inter',
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                        Text(
                                                          'Date: ${session.date ?? 'N/A'}',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 12.sp,
                                                            fontFamily: 'Inter',
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Column(
                                                    children: [
                                                      ElevatedButton(
                                                        onPressed: () async {
                                                          final confirm = await showDialog<
                                                            bool
                                                          >(
                                                            context: context,
                                                            builder:
                                                                (
                                                                  context,
                                                                ) => AlertDialog(
                                                                  title: const Text(
                                                                    "Confirm Cancellation",
                                                                  ),
                                                                  content:
                                                                      const Text(
                                                                        "Are you sure you want to cancel the appointment?",
                                                                      ),
                                                                  actions: [
                                                                    TextButton(
                                                                      onPressed:
                                                                          () => Navigator.of(
                                                                            context,
                                                                          ).pop(
                                                                            false,
                                                                          ),
                                                                      child:
                                                                          const Text(
                                                                            "No",
                                                                          ),
                                                                    ),
                                                                    TextButton(
                                                                      onPressed:
                                                                          () => Navigator.of(
                                                                            context,
                                                                          ).pop(
                                                                            true,
                                                                          ),
                                                                      child:
                                                                          const Text(
                                                                            "Yes",
                                                                          ),
                                                                    ),
                                                                  ],
                                                                ),
                                                          );
                                                          if (confirm == true) {
                                                            setState(() {
                                                              _isCanceling =
                                                                  true;
                                                            });
                                                            await Provider.of<
                                                              SessionProvider
                                                            >(
                                                              context,
                                                              listen: false,
                                                            ).cancelBooking(
                                                              session.bookingId
                                                                  .toString(),
                                                            );
                                                            await Provider.of<
                                                              HistoryProvider
                                                            >(
                                                              context,
                                                              listen: false,
                                                            ).fetchBookedSessions();
                                                            setState(() {
                                                              _isCanceling =
                                                                  false;
                                                            });
                                                          }
                                                        },
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              AppColors
                                                                  .lilacColor,
                                                          foregroundColor:
                                                              Colors.white,
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                horizontal:
                                                                    12.w,
                                                                vertical: 8.h,
                                                              ),
                                                          textStyle: TextStyle(
                                                            fontSize: 12.sp,
                                                          ),
                                                        ),
                                                        child: const Text(
                                                          'Cancel',
                                                        ),
                                                      ),
                                                      SizedBox(height: 8.h),
                                                      ElevatedButton(
                                                        onPressed: () {
                                                          // if (session
                                                          //         .sessionId !=
                                                          //     null) {
                                                          //   Navigator.push(
                                                          //     context,
                                                          //     MaterialPageRoute(
                                                          //       builder:
                                                          //           (
                                                          //             context,
                                                          //           ) =>
                                                          //           PaypalPaymentScreen(
                                                          //             imageUrl:
                                                          //                 '',
                                                          //             itemName:
                                                          //                 session
                                                          //                     .sessionTitle
                                                          //                     ?.toString() ??
                                                          //                 'Appointment Session',
                                                          //             price:
                                                          //                 session.sessionPrice?.toStringAsFixed(
                                                          //                   2,
                                                          //                 ) ??
                                                          //                 '0.00',
                                                          //             selectedTimes: [
                                                          //               session.startTime ??
                                                          //                   '',
                                                          //             ],
                                                          //           ),
                                                          //     ),
                                                          //   );
                                                          // } else {
                                                          //   ScaffoldMessenger.of(
                                                          //     context,
                                                          //   ).showSnackBar(
                                                          //     const SnackBar(
                                                          //       content: Text(
                                                          //         "Invalid session ID",
                                                          //       ),
                                                          //     ),
                                                          //   );
                                                          // }
                                                        },
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              AppColors
                                                                  .lilacColor,
                                                          foregroundColor:
                                                              Colors.white,
                                                          padding:
                                                              EdgeInsets.symmetric(
                                                                horizontal:
                                                                    10.w,
                                                                vertical: 8.h,
                                                              ),
                                                          textStyle: TextStyle(
                                                            fontSize: 12.sp,
                                                          ),
                                                        ),
                                                        child: const Text(
                                                          'Pay Now',
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                  SizedBox(height: 16.h),
                                  _buildToggleOption(
                                    label: 'History',
                                    isVisible: _showHistory,
                                    onTap:
                                        () => setState(
                                          () => _showHistory = !_showHistory,
                                        ),
                                  ),
                                  if (_showHistory) ...[
                                    SizedBox(height: 16.h),
                                    Consumer<HistoryProvider>(
                                      builder: (
                                        context,
                                        sessionProvider,
                                        child,
                                      ) {
                                        if (sessionProvider.successMessage !=
                                            null) {
                                          WidgetsBinding.instance
                                              .addPostFrameCallback((_) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      sessionProvider
                                                          .successMessage!,
                                                    ),
                                                    backgroundColor:
                                                        AppColors.lilacColor,
                                                    duration: const Duration(
                                                      seconds: 3,
                                                    ),
                                                  ),
                                                );
                                                sessionProvider.clearMessages();
                                              });
                                        }
                                        if (sessionProvider.isLoading &&
                                            !_isCanceling) {
                                          return const Center(
                                            child: CircularProgressIndicator(),
                                          );
                                        }
                                        if (sessionProvider.errorMessage !=
                                                null &&
                                            sessionProvider.bookedSessions ==
                                                null) {
                                          return Center(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  sessionProvider.errorMessage!,
                                                  style: TextStyle(
                                                    color: AppColors.lilacColor,
                                                    fontSize: 14.sp,
                                                  ),
                                                ),
                                                SizedBox(height: 10.h),
                                                ElevatedButton(
                                                  onPressed:
                                                      () =>
                                                          sessionProvider
                                                              .fetchBookedSessions(),
                                                  child: const Text('Retry'),
                                                ),
                                              ],
                                            ),
                                          );
                                        }
                                        final allSessions =
                                            sessionProvider
                                                .bookedSessions
                                                ?.data
                                                ?.upcomingSessionDetails
                                                ?.toList() ??
                                            [];
                                        if (allSessions.isEmpty) {
                                          return Center(
                                            child: Text(
                                              'No bookings yet',
                                              style: TextStyle(fontSize: 14.sp),
                                            ),
                                          );
                                        }
                                        return ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount: allSessions.length,
                                          itemBuilder: (context, index) {
                                            final session = allSessions[index];
                                            return Container(
                                              margin: EdgeInsets.symmetric(
                                                horizontal: 18.w,
                                                vertical: 5.h,
                                              ),
                                              padding: EdgeInsets.all(16.w),
                                              decoration: ShapeDecoration(
                                                color: AppColors.borderColor
                                                    .withOpacity(0.4),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        8.r,
                                                      ),
                                                ),
                                              ),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          'Session at ${session.startTime?.toString() ?? 'N/A'}',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14.sp,
                                                            fontFamily: 'Inter',
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                        SizedBox(height: 4.h),
                                                        Text(
                                                          'Status: ${session.status ?? 'booked'}',
                                                          style: TextStyle(
                                                            color: Colors.black
                                                                .withOpacity(
                                                                  0.6,
                                                                ),
                                                            fontSize: 12.sp,
                                                            fontFamily: 'Inter',
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                        SizedBox(height: 4.h),
                                                        Text(
                                                          'Fee: \$${session.sessionPrice?.toStringAsFixed(2) ?? '0.00'}',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 12.sp,
                                                            fontFamily: 'Inter',
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                        Text(
                                                          'Date: ${session.date ?? 'N/A'}',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 12.sp,
                                                            fontFamily: 'Inter',
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (_isCanceling)
                      Container(
                        color: Colors.black.withOpacity(0.5),
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildToggleOption({
    required String label,
    required bool isVisible,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.lilacColor,
              ),
            ),
            Icon(
              isVisible ? Icons.arrow_drop_up : Icons.arrow_drop_down,
              color: AppColors.lilacColor,
              size: 24.sp,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileFieldRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 4,
              child: Text(
                "$label :",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.lilacColor,
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: Text(
                value,
                style: TextStyle(fontSize: 16.sp, color: AppColors.lilacColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
