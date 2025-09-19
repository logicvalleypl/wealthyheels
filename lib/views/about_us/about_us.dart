import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../../utils/colors.dart';
import '../Widgets/CustomButton.dart';
import 'controllers/about_providers.dart'; // Adjust import as needed


class AboutUs extends StatefulWidget {
  const AboutUs({super.key});

  @override
  _AboutUsState createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> {
  @override
  void initState() {
    super.initState();
    // Call the API when the widget is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AboutProvider>(context, listen: false).fetchAboutUsData();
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
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios,
                color: AppColors.borderColor,
              ),
            ),
            title: Text(
              "About Wealthy Heels",
              style: TextStyle(
                color: AppColors.borderColor,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          body: Consumer<AboutProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (provider.errorMessage != null) {
                return Center(child: Text(provider.errorMessage!));
              } else if (provider.aboutData?.data?.staticPages?.isNotEmpty ?? false) {
                final staticPage = provider.aboutData!.data!.staticPages![0];
                return Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 210.h,
                            width: 146.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16.r),
                              child: CachedNetworkImage(
                                imageUrl: staticPage.image ?? 'https://picsum.photos/200/300',
                                fit: BoxFit.cover,
                                placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                                errorWidget: (context, url, error) => const Icon(Icons.error),
                              ),
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  staticPage.title ?? "Company Intro",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.borderColor,
                                  ),
                                ),
                                SizedBox(height: 8.h),
                                Text(
                                  staticPage.content ??
                                      """Description: When you land on a sample web page or open an email template and see content beginning with "lorem ipsum," the page creator placed that apparent gibberish there on purpose.""",
                                  style: TextStyle(fontSize: 12.sp),
                                ),
                                SizedBox(height: 20.h),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30.h),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          "What We Do",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.borderColor,
                          ),
                        ),
                      ),
                      Text(
                        staticPage.content ??
                            """Page layouts look better with something in each section. Web page designers, content writers, and layout artists use lorem ipsum, also known as placeholder copy, to distinguish which areas on a page will hold advertisements, editorials, and filler before the final written content and website designs receive client approval.

Fun Lorem Ipsum text may appear in any size and font to simulate everything you create for your campaigns.""",
                        style: TextStyle(fontSize: 12.sp),
                      ),
                      SizedBox(height: 40.h),
                    ],
                  ),
                );
              } else {
                return const Center(child: Text("No data available"));
              }
            },
          ),
        );
      },
    );
  }
}