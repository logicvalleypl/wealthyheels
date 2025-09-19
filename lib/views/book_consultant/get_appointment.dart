//
//
// import 'package:dio/dio.dart' as dio;
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:table_calendar/table_calendar.dart';
// import '../../utils/colors.dart';
// import '../Widgets/CustomButton.dart';
// import '../paypal_payment/PaypalPaymentScreen.dart';
// import 'controller/session_proivider.dart';
//
// class GetAppointmentScreen extends StatefulWidget {
//   const GetAppointmentScreen({super.key});
//
//   @override
//   _GetAppointmentScreenState createState() => _GetAppointmentScreenState();
// }
//
// class _GetAppointmentScreenState extends State<GetAppointmentScreen> {
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;
//   final Set<int> _selectedIndices = {};
//
//   @override
//   void initState() {
//     super.initState();
//     _focusedDay = DateTime.now();
//     _selectedDay = _focusedDay;
//
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final sessionProvider = Provider.of<SessionProvider>(context, listen: false);
//       // Initialize categories
//       sessionProvider.initializeCategories();
//       // Fetch sessions only for today and future dates
//       if (!_selectedDay!.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
//         final startDate = DateFormat('yyyy-MM-dd').format(_selectedDay!);
//         final endDate = DateFormat('yyyy-MM-dd').format(_selectedDay!.add(const Duration(days: 1)));
//         sessionProvider.fetchSessions(
//           context: context,
//           startDate: startDate,
//           endDate: endDate,
//         );
//       }
//     });
//   }
//
//   int get totalSessions => _selectedIndices.length;
//
//   double get totalFee {
//     final sessionProvider = Provider.of<SessionProvider>(context, listen: false);
//     final sessions = sessionProvider.sessionModel?.data?.sessionDetails;
//     if (sessions == null || sessions.isEmpty) {
//       _selectedIndices.clear(); // Clear invalid indices
//       return 0.0;
//     }
//     final validIndices = _selectedIndices.where((index) => index < sessions.length).toSet();
//     if (validIndices.length != _selectedIndices.length) {
//       _selectedIndices.clear();
//       _selectedIndices.addAll(validIndices); // Update with valid indices
//     }
//     double sum = 0;
//     for (var index in validIndices) {
//       final session = sessions[index];
//       if (session.price != null) {
//         sum += session.price!.toDouble();
//       }
//     }
//     return sum;
//   }
//
//   List<String> get selectedTimes {
//     final sessionProvider = Provider.of<SessionProvider>(context, listen: false);
//     final sessions = sessionProvider.sessionModel?.data?.sessionDetails;
//     if (sessions == null || sessions.isEmpty) {
//       _selectedIndices.clear(); // Clear invalid indices
//       return [];
//     }
//     final validIndices = _selectedIndices.where((index) => index < sessions.length).toSet();
//     if (validIndices.length != _selectedIndices.length) {
//       _selectedIndices.clear();
//       _selectedIndices.addAll(validIndices); // Update with valid indices
//     }
//     return validIndices.map((index) => sessions[index].startTime ?? '').toList();
//   }
//
//   List<int> get selectedSessionIds {
//     final sessionProvider = Provider.of<SessionProvider>(context, listen: false);
//     final sessions = sessionProvider.sessionModel?.data?.sessionDetails;
//     if (sessions == null || sessions.isEmpty) {
//       _selectedIndices.clear(); // Clear invalid indices
//       return [];
//     }
//     final validIndices = _selectedIndices.where((index) => index < sessions.length).toSet();
//     if (validIndices.length != _selectedIndices.length) {
//       _selectedIndices.clear();
//       _selectedIndices.addAll(validIndices); // Update with valid indices
//     }
//     return validIndices.map((index) => sessions[index].sessionId ?? 0).where((id) => id != 0).toList();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(375, 812),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder: (context, child) {
//         return Scaffold(
//           backgroundColor: AppColors.white,
//           appBar: AppBar(
//             backgroundColor: AppColors.white,
//             leading: IconButton(
//               icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
//               onPressed: () => Navigator.pop(context),
//             ),
//             title: Text(
//               "Get your appointment now",
//               style: TextStyle(fontSize: 18.sp, color: AppColors.lilacColor, fontWeight: FontWeight.bold),
//             ),
//             centerTitle: true,
//           ),
//           body: Consumer<SessionProvider>(
//             builder: (context, sessionProvider, child) {
//               final formattedDate = DateFormat('MMM d, yyyy').format(_selectedDay!);
//               final sessions = sessionProvider.sessionModel?.data?.sessionDetails ?? [];
//               final filteredSessions = sessionProvider.selectedCategoryName == 'All Sessions'
//                   ? sessions.asMap().entries.toList()
//                   : sessions.asMap().entries.where((entry) {
//                 final sessionType = entry.value.sessionType ?? '';
//                 return sessionType == sessionProvider.selectedCategoryName;
//               }).toList();
//               return SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     Container(
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Category Dropdown
//                           Padding(
//                             padding: EdgeInsets.only(left: 16.w, top: 16.h, right: 16.w),
//                             child: Row(
//                               children: [
//                                 Text(
//                                   sessionProvider.currentCategoryName,
//                                   style: TextStyle(
//                                     fontSize: 16.sp,
//                                     fontWeight: FontWeight.bold,
//                                     color: AppColors.lilacColor,
//                                   ),
//                                 ),
//                                 Theme(
//                                   data: Theme.of(context).copyWith(
//                                     popupMenuTheme: const PopupMenuThemeData(
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   child: PopupMenuButton<Map<String, dynamic>>(
//                                     onSelected: (value) {
//                                       sessionProvider.setSelectedCategory(value['id'], value['name']);
//                                     },
//                                     itemBuilder: (context) => [
//                                       const PopupMenuItem<Map<String, dynamic>>(
//                                         value: {'id': null, 'name': 'All Sessions'},
//                                         child: Text(
//                                           'All Sessions',
//                                           style: TextStyle(color: AppColors.lilacColor),
//                                         ),
//                                       ),
//                                       const PopupMenuItem<Map<String, dynamic>>(
//                                         value: {'id': 1, 'name': 'Single'},
//                                         child: Text(
//                                           'Single',
//                                           style: TextStyle(color: AppColors.lilacColor),
//                                         ),
//                                       ),
//                                       const PopupMenuItem<Map<String, dynamic>>(
//                                         value: {'id': 2, 'name': 'Group'},
//                                         child: Text(
//                                           'Group',
//                                           style: TextStyle(color: AppColors.lilacColor),
//                                         ),
//                                       ),
//                                     ],
//                                     icon: Icon(
//                                       Icons.keyboard_arrow_down,
//                                       color: AppColors.lilacColor,
//                                       size: 24.r,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(height: 10.h),
//                           // Calendar
//                           Container(
//                             margin: EdgeInsets.all(16.w),
//                             padding: EdgeInsets.all(16.w),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(8.r),
//                             ),
//                             child: TableCalendar(
//                               firstDay: DateTime.utc(2024, 1, 1),
//                               lastDay: DateTime.utc(2090, 12, 31),
//                               focusedDay: _focusedDay,
//                               selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
//                               onDaySelected: (selectedDay, focusedDay) {
//                                 setState(() {
//                                   _selectedDay = selectedDay;
//                                   _focusedDay = focusedDay;
//                                   _selectedIndices.clear();
//                                   final startDate = DateFormat('yyyy-MM-dd').format(_selectedDay!);
//                                   final endDate = DateFormat('yyyy-MM-dd')
//                                       .format(_selectedDay!.add(const Duration(days: 1)));
//                                   sessionProvider.fetchSessions(
//                                     context: context,
//                                     startDate: startDate,
//                                     endDate: endDate,
//                                   );
//                                 });
//                               },
//                               calendarFormat: CalendarFormat.week,
//                               availableGestures: AvailableGestures.horizontalSwipe,
//                               calendarStyle: CalendarStyle(
//                                 todayDecoration: const BoxDecoration(
//                                   color: Colors.black12,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 selectedDecoration: BoxDecoration(
//                                   color: AppColors.lilacColor,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 defaultTextStyle: TextStyle(
//                                   color: Colors.black,
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               headerStyle: HeaderStyle(
//                                 formatButtonVisible: false,
//                                 titleCentered: true,
//                                 titleTextStyle: TextStyle(
//                                   color: Colors.black,
//                                   fontSize: 14.sp,
//                                   fontWeight: FontWeight.w400,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           if (sessionProvider.isLoading)
//                             const Center(child: CircularProgressIndicator())
//                           else if (sessionProvider.errorMessage != null)
//                             Center(
//                               child: Text(
//                                 sessionProvider.errorMessage!,
//                                 style: TextStyle(color: AppColors.lilacColor, fontSize: 14.sp),
//                               ),
//                             )
//                           else if (sessions.isEmpty)
//                               Center(
//                                 child: Text(
//                                   'No data found on this date: $formattedDate',
//                                   style: TextStyle(fontSize: 14.sp),
//                                 ),
//                               )
//                             else
//                               ListView.builder(
//                                 itemCount: sessions.length,
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 itemBuilder: (context, index) {
//                                   if (sessionProvider.selectedCategoryName != 'All Sessions') {
//                                     final session = sessions[index];
//                                     if (session.sessionType != sessionProvider.selectedCategoryName) {
//                                       return const SizedBox.shrink();
//                                     }
//                                   }
//                                   final session = sessions[index];
//                                   bool isSelected = _selectedIndices.contains(index);
//                                   return GestureDetector(
//                                     onLongPress: () {
//                                       setState(() {
//                                         if (isSelected) {
//                                           _selectedIndices.remove(index);
//                                         } else {
//                                           _selectedIndices.add(index);
//                                         }
//                                       });
//                                     },
//                                     child: Container(
//                                       margin: EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.h),
//                                       padding: EdgeInsets.all(16.w),
//                                       decoration: ShapeDecoration(
//                                         color: isSelected ? AppColors.goldColor : AppColors.lilacColor,
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(8.r),
//                                           side: BorderSide(color: AppColors.goldColor, width: 1.5),
//                                         ),
//                                       ),
//                                       child:
//
//                                       Row(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//
//                                           Expanded( // <-- Wrap Column with Expanded
//                                             child: Column(
//                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                               children: [
//                                                 Text(
//                                                   'Fee: \$${session.price?.toStringAsFixed(2) ?? '0.00'}',
//                                                   style: TextStyle(
//                                                     color: Colors.white,
//                                                     fontSize: 14.sp,
//                                                     fontWeight: FontWeight.w500,
//                                                   ),
//                                                 ),
//
//                                                 SizedBox(height: 5.h,),
//                                                 Text(
//                                                   '${session.sessionTitle?.toString() ?? 'No Title'}',
//                                                   style: TextStyle(
//                                                     color: Colors.white,
//                                                     fontSize: 14.sp,
//                                                     fontWeight: FontWeight.w500,
//                                                   ),
//                                                   softWrap: true,
//                                                   maxLines: null,
//                                                   overflow: TextOverflow.visible,
//                                                 ),
//                                                 SizedBox(height: 4.h),
//
//                                                 Row(
//                                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                                   mainAxisAlignment: MainAxisAlignment.start,
//                                                   children: [
//
//                                                   Text(
//                                                     session.startTime ?? '',
//                                                     style: TextStyle(
//                                                       color: Colors.white.withOpacity(0.6),
//                                                       fontSize: 12.sp,
//                                                     ),
//                                                   ),
//                                                   Spacer(),
//                                                   Text(
//                                                     session.date ?? '',
//                                                     style: TextStyle(
//                                                       color: Colors.white.withOpacity(0.6),
//                                                       fontSize: 12.sp,
//                                                     ),
//                                                   ),
//
//                                                   Spacer(),
//
//                                                   Text(
//                                                     session.sessionType ?? '',
//                                                     style: TextStyle(
//                                                       color: Colors.white.withOpacity(0.6),
//                                                       fontSize: 12.sp,
//                                                     ),
//                                                   ),
//
//
//                                                 ],),
//
//                                                 SizedBox(height: 4.h),
//
//                                               ],
//                                             ),
//                                           ),
//                                           const SizedBox(width: 8), // optional spacing between column and button
//                                           const Text(
//                                             "Book Now",
//                                             style: TextStyle(color: Colors.white),
//                                           ),
//                                         ],
//                                       )
//
//                                     ),
//                                   );
//                                 },
//                               ),
//                           SizedBox(height: 20.h),
//
//
//                           Padding(
//                             padding: EdgeInsets.only(left: 200.w),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   'Total Session: $totalSessions',
//                                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
//                                 ),
//                                 Text(
//                                   'Total Fee: \$${totalFee.toStringAsFixed(2)}',
//                                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
//                                 ),
//                                 SizedBox(height: 10.h),
//                                 CustomButton(
//                                   name: 'Pay Now',
//                                   onTap: () {
//                                     if (_selectedIndices.isNotEmpty) {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) => PaypalPaymentScreen(
//                                             imageUrl: '',
//                                             itemName: 'Appointment Sessions',
//                                             price: totalFee.toStringAsFixed(2),
//                                             selectedTimes: selectedTimes,
//                                           ),
//                                         ),
//                                       );
//                                     } else {
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         const SnackBar(content: Text("Please select at least one session to proceed.")),
//                                       );
//                                     }
//                                   },
//                                   height: 46.h,
//                                   width: 114.w,
//                                 ),
//                                 SizedBox(height: 10.h),
//                                 Consumer<SessionProvider>(
//                                   builder: (context, val, child) {
//                                     return CustomButton(
//                                       name: 'Book',
//                                       onTap: () async {
//                                         if (_selectedIndices.isNotEmpty) {
//                                           var ids = selectedSessionIds;
//                                           final startDate = DateFormat('yyyy-MM-dd').format(_selectedDay!);
//                                           final endDate = DateFormat('yyyy-MM-dd')
//                                               .format(_selectedDay!.add(const Duration(days: 1)));
//                                           await val.bookSessions(
//                                             context: context,
//                                             sessionIds: ids,
//                                             startDate: startDate,
//                                             endDate: endDate,
//                                           );
//                                           setState(() {
//                                             _selectedIndices.clear();
//                                           });
//                                         } else {
//                                           ScaffoldMessenger.of(context).showSnackBar(
//                                             const SnackBar(content: Text("Please select at least one session to proceed.")),
//                                           );
//                                         }
//                                       },
//                                       height: 46.h,
//                                       width: 114.w,
//                                     );
//                                   },
//                                 ),
//                                 SizedBox(height: 40.h),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         );
//       },
//     );
//   }
// }


import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../utils/colors.dart';
import '../Widgets/CustomButton.dart';
import '../paypal_payment/PaypalPaymentScreen.dart';
import 'controller/session_proivider.dart';
import 'get_appointment_detail.dart';


class GetAppointmentScreen extends StatefulWidget {
  const GetAppointmentScreen({super.key});

  @override
  _GetAppointmentScreenState createState() => _GetAppointmentScreenState();
}

class _GetAppointmentScreenState extends State<GetAppointmentScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _selectedDay = _focusedDay;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final sessionProvider = Provider.of<SessionProvider>(context, listen: false);
      // Initialize categories
      sessionProvider.initializeCategories();
      // Fetch sessions only for today and future dates
      if (!_selectedDay!.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
        final startDate = DateFormat('yyyy-MM-dd').format(_selectedDay!);
        final endDate = DateFormat('yyyy-MM-dd').format(_selectedDay!.add(const Duration(days: 1)));
        sessionProvider.fetchSessions(
          context: context,
          startDate: startDate,
          endDate: endDate,
        );
      }
    });
  }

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
              "Get your appointment now",
              style: TextStyle(fontSize: 18.sp, color: AppColors.lilacColor, fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
          ),
          body: Consumer<SessionProvider>(
            builder: (context, sessionProvider, child) {
              final formattedDate = DateFormat('MMM d, yyyy').format(_selectedDay!);
              final sessions = sessionProvider.sessionModel?.data?.sessionDetails ?? [];
              final filteredSessions = sessionProvider.selectedCategoryName == 'All Sessions'
                  ? sessions.asMap().entries.toList()
                  : sessions.asMap().entries.where((entry) {
                final sessionType = entry.value.sessionType ?? '';
                return sessionType == sessionProvider.selectedCategoryName;
              }).toList();
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Category Dropdown
                          Padding(
                            padding: EdgeInsets.only(left: 16.w, top: 16.h, right: 16.w),
                            child: Row(
                              children: [
                                Text(
                                  sessionProvider.currentCategoryName,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.lilacColor,
                                  ),
                                ),
                                Theme(
                                  data: Theme.of(context).copyWith(
                                    popupMenuTheme: const PopupMenuThemeData(
                                      color: Colors.white,
                                    ),
                                  ),
                                  child: PopupMenuButton<Map<String, dynamic>>(
                                    onSelected: (value) {
                                      sessionProvider.setSelectedCategory(value['id'], value['name']);
                                    },
                                    itemBuilder: (context) => [
                                      const PopupMenuItem<Map<String, dynamic>>(
                                        value: {'id': null, 'name': 'All Sessions'},
                                        child: Text(
                                          'All Sessions',
                                          style: TextStyle(color: AppColors.lilacColor),
                                        ),
                                      ),
                                      const PopupMenuItem<Map<String, dynamic>>(
                                        value: {'id': 1, 'name': 'Single'},
                                        child: Text(
                                          'Single',
                                          style: TextStyle(color: AppColors.lilacColor),
                                        ),
                                      ),
                                      const PopupMenuItem<Map<String, dynamic>>(
                                        value: {'id': 2, 'name': 'Group'},
                                        child: Text(
                                          'Group',
                                          style: TextStyle(color: AppColors.lilacColor),
                                        ),
                                      ),
                                    ],
                                    icon: Icon(
                                      Icons.keyboard_arrow_down,
                                      color: AppColors.lilacColor,
                                      size: 24.r,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10.h),
                          // Calendar
                          Container(
                            margin: EdgeInsets.all(16.w),
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: TableCalendar(
                              firstDay: DateTime.utc(2024, 1, 1),
                              lastDay: DateTime.utc(2090, 12, 31),
                              focusedDay: _focusedDay,
                              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                              onDaySelected: (selectedDay, focusedDay) {
                                setState(() {
                                  _selectedDay = selectedDay;
                                  _focusedDay = focusedDay;
                                  final startDate = DateFormat('yyyy-MM-dd').format(_selectedDay!);
                                  final endDate = DateFormat('yyyy-MM-dd')
                                      .format(_selectedDay!.add(const Duration(days: 1)));
                                  sessionProvider.fetchSessions(
                                    context: context,
                                    startDate: startDate,
                                    endDate: endDate,
                                  );
                                });
                              },
                              calendarFormat: CalendarFormat.week,
                              availableGestures: AvailableGestures.horizontalSwipe,
                              calendarStyle: CalendarStyle(
                                todayDecoration: const BoxDecoration(
                                  color: Colors.black12,
                                  shape: BoxShape.circle,
                                ),
                                selectedDecoration: BoxDecoration(
                                  color: AppColors.lilacColor,
                                  shape: BoxShape.circle,
                                ),
                                defaultTextStyle: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              headerStyle: HeaderStyle(
                                formatButtonVisible: false,
                                titleCentered: true,
                                titleTextStyle: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                          if (sessionProvider.isLoading)
                            const Center(child: CircularProgressIndicator())
                          else if (sessionProvider.errorMessage != null)
                            Center(
                              child: Text(
                                sessionProvider.errorMessage!,
                                style: TextStyle(color: AppColors.lilacColor, fontSize: 14.sp),
                              ),
                            )
                          else if (sessions.isEmpty)
                              Center(
                                child: Text(
                                  'No data found on this date: $formattedDate',
                                  style: TextStyle(fontSize: 14.sp),
                                ),
                              )
                            else
                              ListView.builder(
                                itemCount: sessions.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  if (sessionProvider.selectedCategoryName != 'All Sessions') {
                                    final session = sessions[index];
                                    if (session.sessionType != sessionProvider.selectedCategoryName) {
                                      return const SizedBox.shrink();
                                    }
                                  }
                                  final session = sessions[index];
                                  return GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => GetAppointmentDetailScreen(
                                            session: session,
                                            selectedDate: _selectedDay!,
                                          ),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      margin: EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.h),
                                      padding: EdgeInsets.all(16.w),
                                      decoration: ShapeDecoration(
                                        color: AppColors.lilacColor,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8.r),
                                          side: BorderSide(color: AppColors.goldColor, width: 1.5),
                                        ),
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Fee: \$${session.price?.toStringAsFixed(2) ?? '0.00'}',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                SizedBox(height: 5.h),
                                                Text(
                                                  '${session.sessionTitle?.toString() ?? 'No Title'}',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  softWrap: true,
                                                  maxLines: null,
                                                  overflow: TextOverflow.visible,
                                                ),
                                                SizedBox(height: 4.h),
                                                Row(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      session.startTime ?? '',
                                                      style: TextStyle(
                                                        color: Colors.white.withOpacity(0.6),
                                                        fontSize: 12.sp,
                                                      ),
                                                    ),
                                                    Spacer(),
                                                    Text(
                                                      session.date ?? '',
                                                      style: TextStyle(
                                                        color: Colors.white.withOpacity(0.6),
                                                        fontSize: 12.sp,
                                                      ),
                                                    ),
                                                    Spacer(),
                                                    Text(
                                                      session.sessionType ?? '',
                                                      style: TextStyle(
                                                        color: Colors.white.withOpacity(0.6),
                                                        fontSize: 12.sp,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 4.h),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                          SizedBox(height: 40.h),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}