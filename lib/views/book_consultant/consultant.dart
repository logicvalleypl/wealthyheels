import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../../model/consultant_model.dart';
import '../../utils/colors.dart';
import '../Widgets/custom_image.dart';
import 'controller/consultant_provider.dart';
import 'get_appointment.dart';

class ConsultantScreen extends StatefulWidget {
  const ConsultantScreen({super.key});

  @override
  _ConsultantScreenState createState() => _ConsultantScreenState();
}

class _ConsultantScreenState extends State<ConsultantScreen> {
  int _page = 1; // Dynamic page state
  int _limit = 2; // Dynamic limit state

  @override
  void initState() {
    super.initState();
    // Fetch consultant data after the first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {

      final consultantProvider = Provider.of<ConsultantProvider>(context, listen: false);
      final consultantModel = consultantProvider.consultantDatass;

      if (consultantModel?.data != null) {
        setState(() {
          _page = consultantModel!.data!.page ?? _page;
          _limit = consultantModel!.data!.limit ?? _limit;
        });
      }

      // Fetch data using dynamic page and limit
      consultantProvider.fetchConsultantData(
        page: _page,
        limit: _limit,
      );
    });
  }

  // Method to load the next page (for pagination)
  void _loadNextPage() {
    final consultantProvider = Provider.of<ConsultantProvider>(context, listen: false);
    final totalPages = consultantProvider.consultantDatass?.data?.totalPages ?? 1;
    if (_page < totalPages) {
      setState(() {
        _page += 1; // Increment page dynamically
      });
      consultantProvider.fetchConsultantData(
        page: _page,
        limit: _limit,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
          onPressed: () {
            Get.back();
          },
        ),
        title: Text(
          "Consultant",
          style: TextStyle(
            fontSize: 16.sp,
            color: AppColors.lilacColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<ConsultantProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.errorMessage != null) {
            return Center(child: Text(provider.errorMessage!));
          } else if (provider.consultantDatass?.data?.consultants?.isNotEmpty ?? false) {

            final consultants = provider.consultantDatass!.data!.consultants!
                .where((c) => (c.firstName?.isNotEmpty ?? false))
                .toList();

            return Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      // Row(
                      //   children: [
                      //     Text(
                      //       "All Categories",
                      //       style: TextStyle(
                      //         fontSize: 14.sp,
                      //         fontWeight: FontWeight.bold,
                      //         color: AppColors.lilacColor,
                      //       ),
                      //     ),
                      //
                      //     //Money Management, Entrepreneurship, Investing, Career Growth
                      //     Theme(
                      //       data: Theme.of(context).copyWith(
                      //         popupMenuTheme: PopupMenuThemeData(
                      //             color: Colors.white // ✅ Yellow background
                      //         ),
                      //       ),
                      //       child: PopupMenuButton<String>(
                      //         onSelected: (value) {
                      //           if (value == 'Personal') {
                      //             // Get.to(() => PersonalScreen());
                      //           }
                      //         },
                      //         itemBuilder: (context) => const [
                      //
                      //           PopupMenuItem<String>(
                      //             value: 'Money Management',
                      //             child: Text(
                      //               'Money Management',
                      //               style: TextStyle(color: Color(0xffC8A2C8)),
                      //             ),
                      //           ),
                      //
                      //           PopupMenuItem<String>(
                      //             value: 'Entrepreneurship',
                      //             child: Text(
                      //               'Entrepreneurship',
                      //               style: TextStyle(color: Color(0xffC8A2C8)),
                      //             ),
                      //           ),
                      //
                      //           PopupMenuItem<String>(
                      //             value: 'Investing',
                      //             child: Text(
                      //               'Investing',
                      //               style: TextStyle(color: Color(0xffC8A2C8)),
                      //             ),
                      //           ),
                      //           PopupMenuItem<String>(
                      //             value: 'Career Growth',
                      //             child: Text(
                      //               'Career Growth',
                      //               style: TextStyle(color: Color(0xffC8A2C8)),
                      //             ),
                      //           ),
                      //
                      //
                      //
                      //
                      //
                      //           PopupMenuItem<String>(
                      //             value: 'Personal',
                      //             child: Text(
                      //               'Personal',
                      //               style: TextStyle(color: Color(0xffC8A2C8)),
                      //             ),
                      //           ),
                      //         ],
                      //         icon: Icon(
                      //           Icons.keyboard_arrow_down,
                      //           color: AppColors.lilacColor,
                      //           size: 24.r,
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),


                      // Padding(
                      //   padding: EdgeInsets.all(8.w),
                      //   child: Text(
                      //     "All Consultants (${consultants.length})",
                      //     style: TextStyle(
                      //       fontSize: 14.sp,
                      //       fontWeight: FontWeight.bold,
                      //       color: AppColors.lilacColor,
                      //     ),
                      //   ),
                      // ),
                      // Add Load More button for pagination
                      // if (provider.consultantDatass!.data!.totalPages! > _page)
                      //   TextButton(
                      //     onPressed: _loadNextPage,
                      //     child: Text(
                      //       "Load More",
                      //       style: TextStyle(
                      //         fontSize: 14.sp,
                      //         color: AppColors.lilacColor,
                      //       ),
                      //     ),
                      //   ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Expanded(
                    child: GridView.builder(
                      // itemCount: consultants.length,
                      itemCount: 1,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.6,
                      ),
                      itemBuilder: (context, index) {
                        final consultant = consultants[index];
                        return InkWell(
                          onTap: () {
                            Get.to(() => const GetAppointmentScreen());
                          },
                          child:
                          Container(
                            padding: EdgeInsets.all(8.r),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: AppColors.white,
                              border: Border.all(
                                color: AppColors.goldColor,
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.shade300,
                                  blurRadius: 4,
                                  offset: const Offset(2, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomImageContainer(
                                  height: 206.h,
                                  width: double.infinity,
                                  imageUrl: consultant.coachpic ??
                                      'https://m.media-amazon.com/images/I/61+lgAO3cML._AC_UF1000,1000_QL80_.jpg',
                                  borderRadius: 10,
                                ),
                                SizedBox(height: 8.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        consultant.firstName ?? 'Unknown',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14.sp,
                                            color: AppColors.lilacColor
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      'ID: ${consultant.userId?.toString() ?? 'N/A'}',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.lilacColor,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  consultant.userTypeLabel != null
                                      ? lastNameValues.reverse[consultant.userTypeLabel] ?? 'Consultant'
                                      : 'Consultant',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: AppColors.lilacColor,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const Center(child: Text("No consultants available"));
          }
        },
      ),
    );
  }
}