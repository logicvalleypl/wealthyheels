


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/views/Widgets/CustomButton.dart';
import '../../utils/colors.dart';
import 'controller/session_proivider.dart';

class BookingScreen extends StatefulWidget {
    const BookingScreen({Key? key}) : super(key: key);

    @override
    _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
    bool _isCanceling = false;

    @override
    void initState() {
        super.initState();
        WidgetsBinding.instance.addPostFrameCallback((_) {
            Provider.of<SessionProvider>(context, listen: false).fetchBookedSessions();
        });
    }

    @override
    Widget build(BuildContext context) {
        return ScreenUtilInit(
            designSize: const Size(375, 812),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
                return Stack(
                    children: [
                        Scaffold(
                            backgroundColor: AppColors.white,
                            appBar: AppBar(
                                backgroundColor: AppColors.white,
                                leading: IconButton(
                                    icon: const Icon(Icons.arrow_back_ios),
                                    onPressed: () {
                                        Navigator.pop(context);
                                    },
                                ),
                                title: Text("My Bookings", style: TextStyle(fontSize: 16.sp)),
                                centerTitle: true,
                            ),
                            body: Consumer<SessionProvider>(
                                builder: (context, sessionProvider, child) {
                                    if (sessionProvider.successMessage != null) {
                                        WidgetsBinding.instance.addPostFrameCallback((_) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                    content: Text(sessionProvider.successMessage!),
                                                    backgroundColor: AppColors.lilacColor,
                                                    duration: const Duration(seconds: 3),
                                                ),
                                            );
                                            sessionProvider.clearMessages();
                                        });
                                    } else if (sessionProvider.errorMessage != null) {
                                        WidgetsBinding.instance.addPostFrameCallback((_) {
                                            sessionProvider.clearMessages();
                                        });
                                    }

                                    if (sessionProvider.isLoading && !_isCanceling) {
                                        return const Center(child: CircularProgressIndicator());
                                    }

                                    if (sessionProvider.errorMessage != null && sessionProvider.bookedSessions == null) {
                                        return Center(
                                            child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                    Text(
                                                        sessionProvider.errorMessage!,
                                                        style: TextStyle(backgroundColor: AppColors.lilacColor, fontSize: 14.sp),
                                                    ),
                                                    SizedBox(height: 10.h),
                                                    ElevatedButton(
                                                        onPressed: () => sessionProvider.fetchBookedSessions(),
                                                        child: const Text('Retry'),
                                                    ),
                                                ],
                                            ),
                                        );
                                    }

                                    // FILTER: Exclude cancelled sessions
                                    final activeSessions = sessionProvider.bookedSessions?.data?.upcomingSessionDetails
                                        ?.where((session) => session.status?.toLowerCase() != 'cancelled')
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
                                        itemCount: activeSessions.length,
                                        itemBuilder: (context, index) {
                                            final session = activeSessions[index];
                                            return Container(
                                                margin: EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.h),
                                                padding: EdgeInsets.all(16.w),
                                                decoration: ShapeDecoration(
                                                    color: AppColors.lilacColor.withOpacity(0.4),
                                                    shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(8.r),
                                                    ),
                                                ),
                                                child: Row(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                        Expanded(
                                                            child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                    Text(
                                                                        'Session at ${session.startTime?.toString() ?? 'N/A'}',
                                                                        style: TextStyle(
                                                                            color: Colors.black,
                                                                            fontSize: 14.sp,
                                                                            fontFamily: 'Inter',
                                                                            fontWeight: FontWeight.w500,
                                                                        ),
                                                                    ),
                                                                    SizedBox(height: 4.h),
                                                                    Text(
                                                                        'Status: ${session.status ?? 'booked'}',
                                                                        style: TextStyle(
                                                                            color: Colors.black.withOpacity(0.6),
                                                                            fontSize: 12.sp,
                                                                            fontFamily: 'Inter',
                                                                            fontWeight: FontWeight.w400,
                                                                        ),
                                                                    ),
                                                                    SizedBox(height: 4.h),
                                                                    Text(
                                                                        'Fee: \$${session.sessionPrice?.toStringAsFixed(2) ?? '0.00'}',
                                                                        style: TextStyle(
                                                                            color: Colors.black,
                                                                            fontSize: 12.sp,
                                                                            fontFamily: 'Inter',
                                                                            fontWeight: FontWeight.w400,
                                                                        ),
                                                                    ),
                                                                    Text(
                                                                        'Date: ${session.date}',
                                                                        style: TextStyle(
                                                                            color: Colors.black,
                                                                            fontSize: 12.sp,
                                                                            fontFamily: 'Inter',
                                                                            fontWeight: FontWeight.w400,
                                                                        ),
                                                                    ),
                                                                ],
                                                            ),
                                                        ),
                                                        ElevatedButton(
                                                            onPressed: () async {
                                                                final confirm = await showDialog<bool>(
                                                                    context: context,
                                                                    builder: (context) => AlertDialog(
                                                                        title: const Text("Confirm Cancellation"),
                                                                        content: const Text("Are you sure you want to cancel the appointment?"),
                                                                        actions: [
                                                                            TextButton(
                                                                                onPressed: () => Navigator.of(context).pop(false),
                                                                                child: const Text("No"),
                                                                            ),
                                                                            TextButton(
                                                                                onPressed: () => Navigator.of(context).pop(true),
                                                                                child: const Text("Yes"),
                                                                            ),
                                                                        ],
                                                                    ),
                                                                );

                                                                if (confirm == true) {
                                                                    setState(() {
                                                                        _isCanceling = true;
                                                                    });
                                                                    await Provider.of<SessionProvider>(context, listen: false)
                                                                        .cancelBooking(session.bookingId.toString());
                                                                    setState(() {
                                                                        _isCanceling = false;
                                                                    });
                                                                }
                                                            },
                                                            style: ElevatedButton.styleFrom(
                                                                backgroundColor: AppColors.lilacColor,
                                                                foregroundColor: Colors.white,
                                                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                                                textStyle: TextStyle(fontSize: 12.sp),
                                                            ),
                                                            child: const Text('Cancel'),
                                                        ),
                                                    ],
                                                ),
                                            );
                                        },
                                    );
                                },
                            ),
                        ),
                        if (_isCanceling)
                            Container(
                                color: Colors.black.withOpacity(0.5),
                                child: const Center(
                                    child: CircularProgressIndicator(),
                                ),
                            ),
                    ],
                );
            },
        );
    }
}