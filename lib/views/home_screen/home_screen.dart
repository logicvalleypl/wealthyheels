// import 'package:flutter/material.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'dart:async';

// import 'package:wealthy_heels/utils/images.dart';
// import 'package:wealthy_heels/views/ReminderModule/ReminderScreen.dart';
// import 'package:wealthy_heels/views/ReminderModule/reminder_dialogue.dart';
// import 'package:wealthy_heels/views/about_us/about_us.dart';
// import 'package:wealthy_heels/views/auth/change_password/change_password.dart';
// import 'package:wealthy_heels/views/auth/login_screen.dart';
// import 'package:wealthy_heels/views/auth/sign_up.dart';
// import 'package:wealthy_heels/views/book_consultant/history.dart';
// import 'package:wealthy_heels/views/book_consultant/session_booking.dart';
// import 'package:wealthy_heels/views/book_detail/book_detail_screen.dart';
// import 'package:wealthy_heels/views/paypal_payment/PaypalPaymentScreen.dart';

// import 'package:wealthy_heels/views/shop/shop_tabbar.dart';
// import 'package:wealthy_heels/views/auth/controllers/login_provider.dart';
// import '../../model/home_model.dart';
// import '../../utils/colors.dart';
// import '../Community/join_community.dart';
// import '../Widgets/CustomButton.dart';
// import '../Widgets/custom_container.dart';
// import '../Widgets/custom_image.dart';
// import '../Widgets/stack_container.dart';
// import '../book_consultant/consultant.dart';
// import '../coach_bio/coach_bio_screen.dart';
// import '../contact_us.dart';
// import '../history/history.dart';
// import '../notification/notifications.dart';
// import '../profile/profile.dart';
// import '../shop/Products.dart';
// import '../shop/courses.dart' show CoursesScreen;
// import '../shop/shops.dart';
// import 'controller/home_controller.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   // Tracks the currently selected index of the bottom navigation bar.
//   int _selectedIndex = 0;

//   // Defines colors for navigation items, ensuring visual consistency.
//   final List<Color> _navItemColors = [
//     AppColors.goldColor, // Home
//     AppColors.goldColor, // Facebook
//     Colors.red, // Instagram
//     Colors.red, // Podcast
//     Colors.red, // TikTok
//   ];

//   void _onNavItemTapped(int index) async {
//     switch (index) {
//       case 1:
//         // Navigate to Facebook page using url_launcher
//         final Uri url = Uri.parse(
//           'https://www.facebook.com/profile.php?id=61574330720078',
//         );
//         if (await canLaunchUrl(url)) {
//           await launchUrl(url, mode: LaunchMode.externalApplication);
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Could not launch Facebook page')),
//           );
//         }
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (context) => const WebViewScreen(
//                   url: 'https://www.instagram.com/wealthyheels.wealth/',
//                   title: 'Instagram',
//                 ),
//           ),
//         );
//         break;
//       case 3:
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (context) => const WebViewScreen(
//                   url:
//                       'https://open.spotify.com/episode/55j6DADxvaAex9Z8sdMNO1?si=xILVnTzSRI-Eldyp7Jpc4Q',
//                   title: 'Podcast',
//                 ),
//           ),
//         );
//         break;

//       case 4:
//         // Navigate to Facebook page using url_launcher
//         final Uri url = Uri.parse('https://www.tiktok.com/@ronaldo');
//         if (await canLaunchUrl(url)) {
//           await launchUrl(url, mode: LaunchMode.externalApplication);
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Could not launch tiktok page')),
//           );
//         }
//         break;

//       // case 4:
//       //   Navigator.push(
//       //     context,
//       //     MaterialPageRoute(
//       //       builder: (context) => const WebViewScreen(
//       //         url: 'https://www.tiktok.com/@ronaldo', // Replace with actual TikTok URL
//       //         title: 'TikTok',
//       //       ),
//       //     ),
//       //   );
//       //   break;

//       default:
//         setState(() {
//           _selectedIndex = index;
//         });
//     }
//   }

//   void _showNewsDialog(BuildContext context, News item) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return LayoutBuilder(
//           builder: (context, constraints) {
//             final dialogWidth = constraints.maxWidth * 0.9;
//             final dialogHeight = constraints.maxHeight * 0.45;
//             return Dialog(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Container(
//                 height: dialogHeight,
//                 width: dialogWidth,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(20),
//                   border: Border.all(color: AppColors.lilacColor, width: 2),
//                 ),
//                 padding: EdgeInsets.all(dialogWidth * 0.04),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       item.title?.toString() ?? 'News Title',
//                       style: TextStyle(
//                         fontSize: dialogWidth * 0.045,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.lilacColor,
//                       ),
//                     ),
//                     SizedBox(height: dialogHeight * 0.01),
//                     CustomImageContainer(
//                       height: dialogHeight * 0.3,
//                       width: double.infinity,
//                       borderRadius: 10,
//                       imageUrl: item.image ?? '',
//                     ),
//                     SizedBox(height: dialogHeight * 0.01),
//                     Expanded(
//                       child: SingleChildScrollView(
//                         child: Text(
//                           item.description?.toString() ??
//                               'No details available.',
//                           style: TextStyle(
//                             fontSize: dialogWidth * 0.03,
//                             color: AppColors.lilacColor,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Align(
//                       alignment: Alignment.bottomRight,
//                       child: CustomButton(
//                         name: 'Close',
//                         onTap: () => Navigator.pop(context),
//                         height: dialogHeight * 0.08,
//                         width: dialogWidth * 0.25,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async => false, // Prevent app closure on back press
//       child: ChangeNotifierProvider(
//         create: (context) {
//           final provider = HomeProvider();
//           provider.fetchHomeData();
//           return provider;
//         },
//         child: Consumer<HomeProvider>(
//           builder: (context, provider, child) {
//             return Scaffold(
//               endDrawer: Drawer(
//                 child: LayoutBuilder(
//                   builder: (context, constraints) {
//                     return ListView(
//                       padding: EdgeInsets.zero,
//                       children: [
//                         DrawerHeader(
//                           child: Text(
//                             'Menu',
//                             style: TextStyle(
//                               fontSize: constraints.maxWidth * 0.06,
//                             ),
//                           ),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.home,
//                           'Home',
//                           () => Navigator.pop(context),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.menu_book_outlined,
//                           'Courses',
//                           () => _navigate(context, CoursesScreen()),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.shopify,
//                           'Books & Resources',
//                           () => _navigate(context, const BooksResources()),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.shopping_basket,
//                           'Shop',
//                           () => _navigate(context, const ShopScreen()),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.manage_accounts,
//                           'Coaching',
//                           () => _navigate(context, CoachBioScreen()),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.people,
//                           'Community',
//                           () => _navigate(context, const JoinCommunityScreen()),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.notifications,
//                           'Notification',
//                           () => _navigate(context, const NotificationsScreen()),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.person,
//                           'Profile',
//                           () => _navigate(context, const ProfileScreen()),
//                         ),
//                         _buildDrawerTile(
//                           context,
//                           Icons.logout,
//                           'Logout',
//                           () async {
//                             await Provider.of<LoginProvider>(
//                               context,
//                               listen: false,
//                             ).logout();
//                             Get.offAll(() => const LoginScreen());
//                           },
//                         ),
//                       ],
//                     );
//                   },
//                 ),
//               ),
//               appBar: AppBar(
//                 backgroundColor: AppColors.white,
//                 // leading: IconButton(
//                 //   // icon: const Icon(Icons.arrow_back_ios),
//                 //   onPressed: () {}, // Disabled to keep user in app
//                 // ),
//                 actions: [
//                   Builder(
//                     builder:
//                         (context) => IconButton(
//                           icon: const Icon(Icons.menu),
//                           onPressed: () => Scaffold.of(context).openEndDrawer(),
//                         ),
//                   ),
//                 ],
//               ),
//               backgroundColor: Colors.white,
//               body: SafeArea(
//                 child: LayoutBuilder(
//                   builder: (context, constraints) {
//                     final width = constraints.maxWidth;
//                     final height = constraints.maxHeight;
//                     return Padding(
//                       padding: EdgeInsets.all(width * 0.04),
//                       child:
//                           provider.isLoading
//                               ? const Center(child: CircularProgressIndicator())
//                               : provider.errorMessage != null
//                               ? Center(child: Text(provider.errorMessage!))
//                               : SingleChildScrollView(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     // Welcome Section
//                                     Row(
//                                       children: [
//                                         Image.asset(
//                                           AppImages.wealthy_life,
//                                           height: 100,
//                                           width: 140,
//                                         ),
//                                         const Spacer(),
//                                         Column(
//                                           children: [
//                                             _buildWelcomeText(width),

//                                             // _buildSignupText(width),
//                                           ],
//                                         ),
//                                       ],
//                                     ),

//                                     // CustomImageContainer(
//                                     //   height: height * 0.19,
//                                     //   width: double.infinity,
//                                     //   borderRadius: 20,
//                                     //   imageUrl: AppImages.title,
//                                     // ),

//                                     // _buildSectionTitle("News", width),
//                                     _buildNewsList(
//                                       width,
//                                       height,
//                                       context,
//                                       provider.homeData?.data?.news ?? [],
//                                     ),
//                                     SizedBox(height: height * 0.02),
//                                     _buildCommunityConsultationRow(
//                                       width,
//                                       height,
//                                       context,
//                                       provider.homeData?.data?.communities ??
//                                           [],
//                                     ),
//                                     SizedBox(height: height * 0.02),
//                                     _buildShopRow(context, width),

//                                     SizedBox(height: height * 0.015),
//                                     _buildShopList(
//                                       context,
//                                       width,
//                                       height,
//                                       provider.homeData?.data?.books ?? [],
//                                     ),
//                                     SizedBox(height: height * 0.08),
//                                   ],
//                                 ),
//                               ),
//                     );
//                   },
//                 ),
//               ),
//               bottomNavigationBar: BottomNavigationBar(
//                 currentIndex: _selectedIndex,
//                 selectedItemColor: _navItemColors[_selectedIndex],
//                 unselectedItemColor: AppColors.lilacColor,
//                 backgroundColor: AppColors.white,
//                 type: BottomNavigationBarType.fixed,
//                 items: [
//                   const BottomNavigationBarItem(
//                     icon: Icon(Icons.home),
//                     label: 'Home',
//                   ),
//                   const BottomNavigationBarItem(
//                     icon: Icon(Icons.facebook),
//                     label: 'Facebook',
//                   ),
//                   BottomNavigationBarItem(
//                     icon: Image.asset(AppImages.insta, width: 25, height: 25),
//                     label: 'Instagram',
//                   ),
//                   const BottomNavigationBarItem(
//                     icon: Icon(Icons.headset_mic),
//                     label: 'Podcast',
//                   ),
//                   const BottomNavigationBarItem(
//                     icon: Icon(Icons.tiktok),
//                     label: 'TikTok',
//                   ), // Added TikTok item
//                 ],
//                 onTap: _onNavItemTapped,
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   ListTile _buildDrawerTile(
//     BuildContext context,
//     IconData icon,
//     String title,
//     VoidCallback onTap,
//   ) {
//     return ListTile(
//       leading: Icon(icon, size: MediaQuery.of(context).size.width * 0.06),
//       title: Text(
//         title,
//         style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.04),
//       ),
//       onTap: onTap,
//     );
//   }

//   void _navigate(BuildContext context, Widget screen) {
//     Navigator.pop(context);
//     Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
//   }

//   Widget _buildWelcomeText(double width) {
//     return RichText(
//       text: TextSpan(
//         text: 'Empowering Ladies\n',
//         style: TextStyle(fontSize: width * 0.05, color: AppColors.purple),
//         children: [
//           TextSpan(
//             text: ' Building Wealth\n',
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: AppColors.purple,
//               fontSize: width * 0.05,
//             ),
//           ),
//           TextSpan(
//             text: '  Creating Legacies',
//             style: TextStyle(color: AppColors.purple, fontSize: width * 0.05),
//           ),
//         ],
//       ),
//     );
//   }

//   /// Builds the signup text with styled spans.
//   ///
//   /// [width] is the screen width for responsive sizing.
//   // Widget _buildSignupText(double width) {
//   //   return RichText(
//   //     text: TextSpan(
//   //       text: 'SignUp',
//   //       style: TextStyle(
//   //         fontSize: width * 0.035,
//   //         color: AppColors.lilacColor,
//   //         fontWeight: FontWeight.bold,
//   //       ),
//   //       children: [
//   //         TextSpan(
//   //           text: ' now to Explore',
//   //           style: TextStyle(
//   //             fontSize: width * 0.03,
//   //             color: Colors.black,
//   //           ),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }

//   Widget _buildSectionTitle(String title, double width) {
//     return Text(
//       title,
//       style: TextStyle(
//         fontSize: width * 0.035,
//         fontWeight: FontWeight.bold,
//         color: AppColors.lilacColor,
//       ),
//     );
//   }

//   // Widget _buildNewsList(
//   //     double width, double height, BuildContext context, List<News> newsItems) {
//   //   return SizedBox(
//   //     height: height * 0.1,
//   //     child: ListView.separated(
//   //       scrollDirection: Axis.horizontal,
//   //       itemCount: newsItems.length,
//   //       separatorBuilder: (context, index) => SizedBox(width: width * 0.03),
//   //       itemBuilder: (context, index) {
//   //         final item = newsItems[index];
//   //         return GestureDetector(
//   //           onTap: () => _showNewsDialog(context, item),
//   //           child: CustomContainer(
//   //             height: height * 0.08,
//   //             width: width * 0.4,
//   //             borderRadius: 5,
//   //             child: Row(
//   //               children: [
//   //                 Padding(
//   //                   padding: EdgeInsets.all(width * 0.02),
//   //                   child: CustomImageContainer(
//   //                     height: height * 0.07,
//   //                     width: width * 0.15,
//   //                     borderRadius: 0,
//   //                     imageUrl: item.image ?? '',
//   //                   ),
//   //                 ),
//   //                 Expanded(
//   //                   child: Text(
//   //                     item.title?.toString() ?? '',
//   //                     style: TextStyle(
//   //                       fontWeight: FontWeight.bold,
//   //                       fontSize: width * 0.029,
//   //                       color: AppColors.lilacColor,
//   //                     ),
//   //                   ),
//   //                 ),
//   //               ],
//   //             ),
//   //           ),
//   //         );
//   //       },
//   //     ),
//   //   );
//   // }

//   Widget _buildNewsList(
//     double width,
//     double height,
//     BuildContext context,
//     List<News> newsItems,
//   ) {
//     final PageController pageController = PageController();
//     final ValueNotifier<int> currentPageNotifier = ValueNotifier<int>(0);
//     Timer? timer;
//     int currentPage = 0;

//     if (newsItems.isNotEmpty) {
//       timer = Timer.periodic(const Duration(seconds: 3), (Timer t) {
//         if (currentPage < newsItems.length - 1) {
//           currentPage++;
//         } else {
//           currentPage = 0;
//         }
//         pageController.animateToPage(
//           currentPage,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeInOut,
//         );
//         currentPageNotifier.value = currentPage;
//       });
//     }

//     return SizedBox(
//       height: height * 0.249,
//       child: Stack(
//         children: [
//           PageView.builder(
//             controller: pageController,
//             itemCount: newsItems.length,
//             onPageChanged: (int page) {
//               currentPage = page;
//               currentPageNotifier.value = page;
//             },
//             itemBuilder: (context, index) {
//               final item = newsItems[index];
//               return GestureDetector(
//                 onTap: () => _showNewsDialog(context, item),
//                 child: CustomImageContainer(
//                   height: height * 0.226,
//                   width: width * 0.9,
//                   borderRadius: 12,
//                   imageUrl: item.image ?? '',
//                 ),
//               );
//             },
//           ),
//           // if (newsItems.length > 1)
//           //   Positioned(
//           //     bottom: 0,
//           //     left: 0,
//           //     right: 0,
//           //     child: ValueListenableBuilder<int>(
//           //       valueListenable: currentPageNotifier,
//           //       builder: (context, value, _) {
//           //         return Row(
//           //           mainAxisAlignment: MainAxisAlignment.center,
//           //           children: List.generate(
//           //             newsItems.length,
//           //             (index) => Container(
//           //               margin: const EdgeInsets.symmetric(horizontal: 4.0),
//           //               width: 8.0,
//           //               height: 8.0,
//           //               decoration: BoxDecoration(
//           //                 shape: BoxShape.circle,
//           //                 color:
//           //                     value == index
//           //                         ? AppColors.lilacColor
//           //                         : AppColors.lilacColor.withOpacity(0.5),
//           //               ),
//           //             ),
//           //           ),
//           //         );
//           //       },
//           //     ),
//           //   ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCommunityConsultationRow(
//     double width,
//     double height,
//     BuildContext context,
//     List<Community> communities,
//   ) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return Row(
//           children: [
//             // First column
//             Expanded(
//               flex: 6,
//               child: InkWell(
//                 onTap: () => Get.to(() => const JoinCommunityScreen()),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Text first
//                     Text(
//                       'Community',
//                       style: TextStyle(
//                         fontSize: width * 0.045,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.lilacColor,
//                       ),
//                     ),
//                     SizedBox(height: height * 0.015),
//                     // Then image
//                     StackContainer(
//                       height: height * 0.2,
//                       imageUrl:
//                           'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_u-Vd6K3JPS4havrTKzinWRyskA75PvbGYg&s',
//                       name: 'Join our Community',
//                       borderRadius: 12,
//                       width: double.infinity,
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(width: width * 0.06),

//             // Second column
//             Expanded(
//               flex: 3,
//               child: InkWell(
//                 onTap: () => Get.to(() => CoachBioScreen()),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Consultations',
//                       style: TextStyle(
//                         fontSize: width * 0.043,
//                         fontWeight: FontWeight.bold,
//                         color: AppColors.lilacColor,
//                       ),
//                     ),
//                     SizedBox(height: height * 0.015),
//                     StackContainer(
//                       height: height * 0.2,
//                       imageUrl:
//                           'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQo0zXkWAg6qUXqAO7PdVv_Xc27Z0aSgBe7qg&s',
//                       name: 'Book \n Consultants',
//                       borderRadius: 12,
//                       width: double.infinity,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// Widget _buildSectionTitle(String title, double width) {
//   return Text(
//     title,
//     style: TextStyle(
//       fontSize: width * 0.045,
//       fontWeight: FontWeight.bold,
//       color: AppColors.lilacColor,
//     ),
//   );
// }

// Widget _buildShopRow(BuildContext context, double width) {
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//     children: [
//       _buildSectionTitle("Shop", width), // Make sure this function exists
//       InkWell(
//         onTap:
//             () =>
//                 Get.to(() => const ShopScreen()), // Added const for performance
//         child: Text(
//           "View All",
//           style: TextStyle(
//             fontSize: width * 0.035,
//             fontWeight: FontWeight.bold,
//             color: AppColors.lilacColor,
//           ),
//         ),
//       ),
//     ],
//   );
// }

// Widget _buildShopList(
//   BuildContext context,
//   double width,
//   double height,
//   List<Book> books,
// ) {
//   return SizedBox(
//     height: height * 0.36,
//     child: ListView.builder(
//       scrollDirection: Axis.horizontal,
//       itemCount: books.length,
//       itemBuilder: (context, index) {
//         final book = books[index];
//         return Padding(
//           padding: EdgeInsets.symmetric(horizontal: width * 0.01),
//           child: Container(
//             width: width * 0.28,
//             // FIXED HEIGHT TO MAKE ITEMS UNIFORM
//             height: height * 0.30, // You can adjust as needed
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 GestureDetector(
//                   onTap: () {
//                     Get.to(
//                       () => BookDetailScreen(
//                         imageUrl: book.image ?? '',
//                         itemName: book.title ?? '',
//                         price: '\$${book.charges ?? 0}',
//                         desc: book.description?.toString() ?? '',
//                       ),
//                     );
//                   },
//                   child: CustomImageContainer(
//                     height: height * 0.18,
//                     width: width * 0.25,
//                     borderRadius: 16,
//                     imageUrl: book.image ?? '',
//                   ),
//                 ),
//                 SizedBox(height: height * 0.01),
//                 SizedBox(
//                   height: height * 0.035, // FIX TITLE HEIGHT
//                   child: Text(
//                     book.title != null && book.title!.length > 15
//                         ? '${book.title!.substring(0, 15)}...'
//                         : (book.title ?? ''),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontSize: width * 0.035,
//                       fontWeight: FontWeight.bold,
//                       color: AppColors.lilacColor,
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: height * 0.009),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       '\$${book.charges ?? 0}',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: width * 0.035,
//                         color: AppColors.lilacColor,
//                       ),
//                     ),
//                     InkWell(
//                       onTap: () {
//                         Get.to(
//                           () => PaypalPaymentScreen(
//                             imageUrl: book.image ?? '',
//                             itemName: book.title ?? '',
//                             price: '\$${book.charges ?? 0}',
//                           ),
//                         );
//                       },
//                       child: Icon(
//                         Icons.shopping_cart_outlined,
//                         color: AppColors.lilacColor,
//                         size: width * 0.045,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     ),
//   );
// }

// class WebViewScreen extends StatefulWidget {
//   final String url;
//   final String title;

//   const WebViewScreen({super.key, required this.url, required this.title});

//   @override
//   State<WebViewScreen> createState() => _WebViewScreenState();
// }

// class _WebViewScreenState extends State<WebViewScreen> {
//   InAppWebViewController? _webViewController;
//   double _progress = 0.0;
//   bool _hasError = false;
//   String _errorMessage = '';
//   final Set<String> _loadedUrls = <String>{};

//   @override
//   void dispose() {
//     _webViewController?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         if (await _webViewController?.canGoBack() ?? false) {
//           _webViewController?.goBack();
//           return false;
//         }
//         return true;
//       },
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text(widget.title),
//           backgroundColor: AppColors.white,
//         ),
//         body: Stack(
//           children: [
//             if (_hasError)
//               Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text(
//                       _errorMessage,
//                       style: const TextStyle(color: Colors.red, fontSize: 16),
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(height: 20),
//                     CustomButton(
//                       name: 'Return to Home',
//                       onTap: () => Navigator.pop(context),
//                       height: 50,
//                       width: 150,
//                     ),
//                   ],
//                 ),
//               )
//             else
//               InAppWebView(
//                 initialUrlRequest: URLRequest(url: WebUri(widget.url)),
//                 initialSettings: InAppWebViewSettings(
//                   useShouldOverrideUrlLoading: true,
//                   userAgent:
//                       'Mozilla/5.0 (Linux; Android 10; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.120 Mobile Safari/537.36',
//                   javaScriptEnabled: true,
//                   domStorageEnabled: true,
//                   mixedContentMode: MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,
//                   cacheEnabled: false,
//                 ),
//                 onWebViewCreated: (controller) {
//                   _webViewController = controller;
//                 },
//                 onProgressChanged: (controller, progress) {
//                   setState(() {
//                     _progress = progress / 100;
//                   });
//                 },
//                 shouldOverrideUrlLoading: (controller, navigationAction) async {
//                   final url = navigationAction.request.url.toString();

//                   // Detect and prevent redirect loops
//                   if (_loadedUrls.contains(url)) {
//                     setState(() {
//                       _hasError = true;
//                       _errorMessage =
//                           'Redirect loop detected. Please try again later.';
//                     });
//                     return NavigationActionPolicy.CANCEL;
//                   }
//                   _loadedUrls.add(url);

//                   // Handle unsupported URL schemes
//                   if (url.startsWith('intent://') ||
//                       url.startsWith('ig://') ||
//                       url.startsWith('twitter://') ||
//                       url.startsWith('youtube://') ||
//                       url.startsWith('tiktok://')) {
//                     // Extract fallback URL from intent schemes
//                     final fallbackUrlMatch = RegExp(
//                       r'S\.browser_fallback_url=([^;]+)',
//                     ).firstMatch(url);
//                     if (fallbackUrlMatch != null) {
//                       final fallbackUrl = Uri.decodeFull(
//                         fallbackUrlMatch.group(1)!,
//                       );
//                       if (!_loadedUrls.contains(fallbackUrl)) {
//                         _loadedUrls.add(fallbackUrl);
//                         controller.loadUrl(
//                           urlRequest: URLRequest(url: WebUri(fallbackUrl)),
//                         );
//                         return NavigationActionPolicy.CANCEL;
//                       }
//                     }

//                     // Attempt to launch URL in external application
//                     try {
//                       final uri = Uri.parse(url);
//                       if (await canLaunchUrl(uri)) {
//                         await launchUrl(
//                           uri,
//                           mode: LaunchMode.externalApplication,
//                         );
//                         return NavigationActionPolicy.CANCEL;
//                       }
//                     } catch (e) {
//                       debugPrint('Error launching URL: $e');
//                     }

//                     // Show error UI for unsupported schemes
//                     setState(() {
//                       _hasError = true;
//                       _errorMessage =
//                           'Unable to load this page. Please try again later.';
//                     });
//                     return NavigationActionPolicy.CANCEL;
//                   }

//                   // Allow supported URLs
//                   if (_isSupportedSocialMediaUrl(url)) {
//                     return NavigationActionPolicy.ALLOW;
//                   }
//                   if (url.startsWith('http') || url.startsWith('https')) {
//                     return NavigationActionPolicy.ALLOW;
//                   }

//                   // Block unsupported schemes
//                   debugPrint('Blocked unsupported URL scheme: $url');
//                   setState(() {
//                     _hasError = true;
//                     _errorMessage = 'Unsupported URL scheme detected.';
//                   });
//                   return NavigationActionPolicy.CANCEL;
//                 },
//                 onReceivedError: (controller, request, error) {
//                   debugPrint(
//                     'WebView error: ${error.description} for URL: ${request.url}',
//                   );

//                   // Clear loaded URLs to allow retry on navigation back
//                   _loadedUrls.clear();

//                   // Show error UI immediately
//                   setState(() {
//                     _hasError = true;
//                     _errorMessage =
//                         'Failed to load page: ${error.description}.';
//                   });
//                 },
//                 onConsoleMessage: (controller, consoleMessage) {
//                   debugPrint('WebView console: ${consoleMessage.message}');
//                 },
//               ),
//             if (_progress < 1.0 && !_hasError)
//               LinearProgressIndicator(
//                 value: _progress,
//                 color: AppColors.goldColor,
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   String _getFallbackUrl(String url) {
//     if (url.contains('instagram.com') || url.startsWith('ig://')) {
//       return 'https://m.instagram.com';
//     } else if (url.contains('youtube.com') || url.startsWith('youtube://')) {
//       return 'https://m.youtube.com';
//     } else if (url.contains('twitter.com') || url.startsWith('twitter://')) {
//       return 'https://mobile.twitter.com';
//     } else if (url.contains('tiktok.com') || url.startsWith('tiktok://')) {
//       return 'https://www.tiktok.com';
//     }
//     return widget.url;
//   }

//   bool _isSupportedSocialMediaUrl(String url) {
//     return url.contains('m.instagram.com') ||
//         url.contains('instagram.com') ||
//         url.contains('m.youtube.com') ||
//         url.contains('youtube.com') ||
//         url.contains('mobile.twitter.com') ||
//         url.contains('twitter.com') ||
//         url.contains('tiktok.com');
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wealthy_heels/utils/app_constant.dart';
import 'package:wealthy_heels/utils/images.dart';
import 'package:wealthy_heels/views/ReminderModule/ReminderScreen.dart';
import 'package:wealthy_heels/views/ReminderModule/reminder_dialogue.dart';
import 'package:wealthy_heels/views/about_us/about_us.dart';
import 'package:wealthy_heels/views/auth/change_password/change_password.dart';
import 'package:wealthy_heels/views/auth/login_screen.dart';
import 'package:wealthy_heels/views/auth/sign_up.dart';
import 'package:wealthy_heels/views/book_consultant/history.dart';
import 'package:wealthy_heels/views/book_consultant/session_booking.dart';
import 'package:wealthy_heels/views/book_detail/book_detail_screen.dart';
import 'package:wealthy_heels/views/paypal_payment/PaypalPaymentScreen.dart';
import 'package:wealthy_heels/views/shop/book_templates.dart';
import 'package:wealthy_heels/views/shop/shop_tabbar.dart';
import 'package:wealthy_heels/views/auth/controllers/login_provider.dart';
import '../../model/home_model.dart';
import '../../utils/colors.dart';
import '../Community/join_community.dart';
import '../Widgets/CustomButton.dart';
import '../Widgets/custom_container.dart';
import '../Widgets/custom_image.dart';
import '../Widgets/stack_container.dart';
import '../book_consultant/consultant.dart';
import '../coach_bio/coach_bio_screen.dart';
import '../contact_us.dart';
import '../history/history.dart';
import '../notification/notifications.dart';
import '../profile/profile.dart';
import '../shop/Products.dart';
import '../shop/courses.dart' show CoursesScreen;
import '../shop/shops.dart';
import 'controller/home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Color> _navItemColors = [
    AppColors.goldColor, // Home
    AppColors.goldColor, // Facebook
    Colors.red, // Instagram
    Colors.red, // Podcast
    Colors.red, // TikTok
  ];
  Timer? _newsTimer; // Declare timer as instance variable for disposal

  @override
  void dispose() {
    _newsTimer?.cancel(); // Cancel timer on widget disposal
    super.dispose();
  }

  void _onNavItemTapped(int index) async {
    switch (index) {
      case 1:
        final Uri url = Uri.parse(
          'https://www.facebook.com/profile.php?id=61574330720078',
        );
        if (await canLaunchUrl(url)) {
          await launchUrl(url, mode: LaunchMode.externalApplication);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not launch Facebook page')),
          );
        }
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => const WebViewScreen(
                  url: 'https://www.instagram.com/wealthyheels.wealth/',
                  title: 'Instagram',
                ),
          ),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => const WebViewScreen(
                  url:
                      'https://open.spotify.com/episode/55j6DADxvaAex9Z8sdMNO1?si=xILVnTzSRI-Eldyp7Jpc4Q',
                  title: 'Podcast',
                ),
          ),
        );
        break;
      case 4:
        final Uri url = Uri.parse('https://www.tiktok.com/@ronaldo');
        if (await canLaunchUrl(url)) {
          await launchUrl(url, mode: LaunchMode.externalApplication);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not launch TikTok page')),
          );
        }
        break;
      case 5:
        final Uri url = Uri.parse(
          'https://www.youtube.com/channel/UCFPSoafQXnrVCe-23XlUyPA',
        );
        if (await canLaunchUrl(url)) {
          await launchUrl(url, mode: LaunchMode.externalApplication);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not launch YouTube page')),
          );
        }
        break;
      default:
        setState(() {
          _selectedIndex = index;
        });
    }
  }

  void _showNewsDialog(BuildContext context, News item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final dialogWidth = constraints.maxWidth * 0.9;
            final dialogHeight = constraints.maxHeight * 0.45;
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                height: dialogHeight,
                width: dialogWidth,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.lilacColor, width: 2),
                ),
                padding: EdgeInsets.all(dialogWidth * 0.04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title?.toString() ?? 'News Title',
                      style: TextStyle(
                        fontSize: dialogWidth * 0.045,
                        fontWeight: FontWeight.bold,
                        color: AppColors.lilacColor,
                      ),
                    ),
                    SizedBox(height: dialogHeight * 0.01),
                    CustomImageContainer(
                      height: dialogHeight * 0.3,
                      width: double.infinity,
                      borderRadius: 10,
                      imageUrl: item.image ?? '',
                    ),
                    SizedBox(height: dialogHeight * 0.01),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          item.description?.toString() ??
                              'No details available.',
                          style: TextStyle(
                            fontSize: dialogWidth * 0.03,
                            color: AppColors.lilacColor,
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: CustomButton(
                        name: 'Close',
                        onTap: () => Navigator.pop(context),
                        height: dialogHeight * 0.08,
                        width: dialogWidth * 0.25,
                      ),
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

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: ChangeNotifierProvider(
        create: (context) {
          final provider = HomeProvider();
          provider.fetchHomeData();
          return provider;
        },
        child: Consumer<HomeProvider>(
          builder: (context, provider, child) {
            return Scaffold(
              endDrawer: Drawer(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        DrawerHeader(
                          child: Text(
                            'Menu',
                            style: TextStyle(
                              fontSize: constraints.maxWidth * 0.06,
                            ),
                          ),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.home,
                          'Home',
                          () => Navigator.pop(context),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.menu_book_outlined,
                          'Courses',
                          () => _navigate(context, CoursesScreen()),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.shopify,
                          'Books & Resources',
                          () => _navigate(context, const BooksResources()),
                        ),

                        _buildDrawerTile(
                          context,
                          Icons.library_books,
                          'Templates',
                          () => _navigate(context, BookTemplates()),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.shopping_basket,
                          'Shop',
                          () => _navigate(context, const ShopScreen()),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.manage_accounts,
                          'Coaching',
                          () => _navigate(context, CoachBioScreen()),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.people,
                          'Community',
                          () => _navigate(context, const JoinCommunityScreen()),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.notifications,
                          'Notification',
                          () => _navigate(context, const NotificationsScreen()),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.person,
                          'Profile',
                          () => _navigate(context, const ProfileScreen()),
                        ),
                        _buildDrawerTile(
                          context,
                          Icons.logout,
                          'Logout',
                          () async {
                            await Provider.of<LoginProvider>(
                              context,
                              listen: false,
                            ).logout();
                            Get.offAll(() => const LoginScreen());
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
              appBar: AppBar(
                backgroundColor: AppColors.white,
                actions: [
                  Builder(
                    builder:
                        (context) => IconButton(
                          icon: const Icon(Icons.menu),
                          onPressed: () => Scaffold.of(context).openEndDrawer(),
                        ),
                  ),
                ],
              ),
              backgroundColor: Colors.white,
              body: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final height = constraints.maxHeight;
                    return Padding(
                      padding: EdgeInsets.all(width * 0.04),
                      child:
                          provider.isLoading
                              ? const Center(child: CircularProgressIndicator())
                              : provider.errorMessage != null
                              ? Center(child: Text(provider.errorMessage!))
                              : SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          AppImages.wealthy_life,
                                          height: 100,
                                          width: 140,
                                        ),
                                        const Spacer(),
                                        Column(
                                          children: [_buildWelcomeText(width)],
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: height * 0.02),
                                    _buildNewsList(
                                      width,
                                      height,
                                      context,
                                      provider.homeData?.data?.news ?? [],
                                    ),
                                    SizedBox(height: height * 0.02),
                                    _buildCommunityConsultationRow(
                                      width,
                                      height,
                                      context,
                                      provider.homeData?.data?.communities ??
                                          [],
                                    ),
                                    SizedBox(height: height * 0.02),
                                    _buildShopRow(context, width),
                                    SizedBox(height: height * 0.015),
                                    _buildShopList(
                                      context,
                                      width,
                                      height,
                                      provider.homeData?.data?.books ?? [],
                                    ),
                                  ],
                                ),
                              ),
                    );
                  },
                ),
              ),
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: _selectedIndex,
                selectedItemColor: _navItemColors[_selectedIndex],
                unselectedItemColor: AppColors.lilacColor,
                backgroundColor: AppColors.white,
                type: BottomNavigationBarType.fixed,
                items: [
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.facebook),
                    label: 'Facebook',
                  ),
                  BottomNavigationBarItem(
                    icon: Image.asset(AppImages.insta, width: 25, height: 25),
                    label: 'Instagram',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.headset_mic),
                    label: 'Podcast',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.tiktok),
                    label: 'TikTok',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(FontAwesomeIcons.youtube),
                    label: 'YouTube',
                  ),
                ],
                onTap: _onNavItemTapped,
              ),
            );
          },
        ),
      ),
    );
  }

  ListTile _buildDrawerTile(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, size: MediaQuery.of(context).size.width * 0.06),
      title: Text(
        title,
        style: TextStyle(fontSize: MediaQuery.of(context).size.width * 0.04),
      ),
      onTap: onTap,
    );
  }

  void _navigate(BuildContext context, Widget screen) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  Widget _buildWelcomeText(double width) {
    return RichText(
      text: TextSpan(
        text: 'Empowering Ladies\n',
        style: TextStyle(fontSize: width * 0.05, color: AppColors.purple),
        children: [
          TextSpan(
            text: ' Building Wealth\n',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.purple,
              fontSize: width * 0.05,
            ),
          ),
          TextSpan(
            text: '  Creating Legacies',
            style: TextStyle(color: AppColors.purple, fontSize: width * 0.05),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, double width) {
    return Text(
      title,
      style: TextStyle(
        fontSize: width * 0.045,
        fontWeight: FontWeight.bold,
        color: AppColors.lilacColor,
      ),
    );
  }

  Widget _buildNewsList(
    double width,
    double height,
    BuildContext context,
    List<News> newsItems,
  ) {
    if (newsItems.isEmpty) {
      return SizedBox(
        height: height * 0.249,
        child: Center(
          child: Text(
            'No news available',
            style: TextStyle(
              fontSize: width * 0.045,
              color: AppColors.lilacColor,
            ),
          ),
        ),
      );
    }

    final PageController pageController = PageController();
    final ValueNotifier<int> currentPageNotifier = ValueNotifier<int>(0);
    int currentPage = 0;

    // Start timer only if widget is mounted and newsItems is not empty
    _newsTimer?.cancel(); // Cancel any existing timer
    _newsTimer = Timer.periodic(const Duration(seconds: 3), (Timer t) {
      if (mounted && newsItems.isNotEmpty) {
        if (currentPage < newsItems.length - 1) {
          currentPage++;
        } else {
          currentPage = 0;
        }
        pageController.animateToPage(
          currentPage,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        currentPageNotifier.value = currentPage;
      }
    });

    return SizedBox(
      height: height * 0.249,
      child: Stack(
        children: [
          PageView.builder(
            controller: pageController,
            itemCount: newsItems.length,
            onPageChanged: (int page) {
              currentPage = page;
              currentPageNotifier.value = page;
            },
            itemBuilder: (context, index) {
              final item = newsItems[index];
              return GestureDetector(
                onTap: () => _showNewsDialog(context, item),
                child: CustomImageContainer(
                  height: height * 0.226,
                  width: width * 0.9,
                  borderRadius: 12,
                  imageUrl: item.image ?? '',
                ),
              );
            },
          ),
          // Uncomment to add page indicators
          /*
          if (newsItems.length > 1)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: ValueListenableBuilder<int>(
                valueListenable: currentPageNotifier,
                builder: (context, value, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      newsItems.length,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4.0),
                        width: 8.0,
                        height: 8.0,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: value == index
                              ? AppColors.lilacColor
                              : AppColors.lilacColor.withOpacity(0.5),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          */
        ],
      ),
    );
  }

  Widget _buildCommunityConsultationRow(
    double width,
    double height,
    BuildContext context,
    List<Community> communities,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          children: [
            Expanded(
              flex: 6,
              child: InkWell(
                onTap: () => Get.to(() => const JoinCommunityScreen()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Community',
                      style: TextStyle(
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.bold,
                        color: AppColors.lilacColor,
                      ),
                    ),
                    SizedBox(height: height * 0.015),
                    StackContainer(
                      height: height * 0.2,
                      imageUrl:
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_u-Vd6K3JPS4havrTKzinWRyskA75PvbGYg&s',
                      name: 'Join our Community',
                      borderRadius: 12,
                      width: double.infinity,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: width * 0.06),
            Expanded(
              flex: 3,
              child: InkWell(
                onTap: () => Get.to(() => CoachBioScreen()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Consultations',
                      style: TextStyle(
                        fontSize: width * 0.043,
                        fontWeight: FontWeight.bold,
                        color: AppColors.lilacColor,
                      ),
                    ),
                    SizedBox(height: height * 0.015),
                    StackContainer(
                      height: height * 0.2,
                      imageUrl:
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQo0zXkWAg6qUXqAO7PdVv_Xc27Z0aSgBe7qg&s',
                      name: 'Book \n Consultants',
                      borderRadius: 12,
                      width: double.infinity,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildShopRow(BuildContext context, double width) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSectionTitle("Shop", width),
        InkWell(
          onTap: () => Get.to(() => const ShopScreen()),
          child: Text(
            "View All",
            style: TextStyle(
              fontSize: width * 0.035,
              fontWeight: FontWeight.bold,
              color: AppColors.lilacColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShopList(
    BuildContext context,
    double width,
    double height,
    List<Book> books,
  ) {
    return SizedBox(
      height: height * 0.36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.01),
            child: Container(
              width: width * 0.28,
              height: height * 0.30,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(
                        () => BookDetailScreen(
                          type: 'book',
                          id: book.id.toString(),
                          imageUrl: book.image ?? '',
                          itemName: book.title ?? '',
                          price: '\$${book.charges ?? 0}',
                          desc: book.description?.toString() ?? '',
                        ),
                      );
                    },
                    child: CustomImageContainer(
                      height: height * 0.18,
                      width: width * 0.25,
                      borderRadius: 16,
                      imageUrl: book.image ?? '',
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  SizedBox(
                    height: height * 0.035,
                    child: Text(
                      book.title != null && book.title!.length > 15
                          ? '${book.title!.substring(0, 15)}...'
                          : (book.title ?? ''),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.bold,
                        color: AppColors.lilacColor,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.009),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${book.charges ?? 0}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: width * 0.035,
                          color: AppColors.lilacColor,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Get.to(
                            () => PaypalPaymentScreen(
                              id: book.id.toString(),
                              type: 'book',
                              imageUrl: book.image ?? '',

                              itemName: book.title ?? '',
                              price: '\$${book.charges ?? 0}',
                            ),
                          );
                        },
                        child: Icon(
                          Icons.shopping_cart_outlined,
                          color: AppColors.lilacColor,
                          size: width * 0.045,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  const WebViewScreen({super.key, required this.url, required this.title});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  InAppWebViewController? _webViewController;
  double _progress = 0.0;
  bool _hasError = false;
  String _errorMessage = '';
  final Set<String> _loadedUrls = <String>{};

  @override
  void dispose() {
    _webViewController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          backgroundColor: AppColors.white,
        ),
        body: Stack(
          children: [
            if (_hasError)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _errorMessage,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      name: 'Return to Home',
                      onTap: () => Navigator.pop(context),
                      height: 50,
                      width: 150,
                    ),
                  ],
                ),
              )
            else
              InAppWebView(
                initialUrlRequest: URLRequest(url: WebUri(widget.url)),
                initialSettings: InAppWebViewSettings(
                  useShouldOverrideUrlLoading: true,
                  userAgent:
                      'Mozilla/5.0 (Linux; Android 10; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.120 Mobile Safari/537.36',
                  javaScriptEnabled: true,
                  domStorageEnabled: true,
                  mixedContentMode: MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,
                  cacheEnabled: false,
                ),
                onWebViewCreated: (controller) {
                  _webViewController = controller;
                },
                onProgressChanged: (controller, progress) {
                  setState(() {
                    _progress = progress / 100;
                  });
                },
                shouldOverrideUrlLoading: (controller, navigationAction) async {
                  final url = navigationAction.request.url.toString();

                  if (_loadedUrls.contains(url)) {
                    setState(() {
                      _hasError = true;
                      _errorMessage =
                          'Redirect loop detected. Please try again later.';
                    });
                    return NavigationActionPolicy.CANCEL;
                  }
                  _loadedUrls.add(url);

                  if (url.startsWith('intent://') ||
                      url.startsWith('ig://') ||
                      url.startsWith('twitter://') ||
                      url.startsWith('youtube://') ||
                      url.startsWith('tiktok://')) {
                    final fallbackUrlMatch = RegExp(
                      r'S\.browser_fallback_url=([^;]+)',
                    ).firstMatch(url);
                    if (fallbackUrlMatch != null) {
                      final fallbackUrl = Uri.decodeFull(
                        fallbackUrlMatch.group(1)!,
                      );
                      if (!_loadedUrls.contains(fallbackUrl)) {
                        _loadedUrls.add(fallbackUrl);
                        controller.loadUrl(
                          urlRequest: URLRequest(url: WebUri(fallbackUrl)),
                        );
                        return NavigationActionPolicy.CANCEL;
                      }
                    }

                    try {
                      final uri = Uri.parse(url);
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(
                          uri,
                          mode: LaunchMode.externalApplication,
                        );
                        return NavigationActionPolicy.CANCEL;
                      }
                    } catch (e) {
                      debugPrint('Error launching URL: $e');
                    }

                    setState(() {
                      _hasError = true;
                      _errorMessage =
                          'Unable to load this page. Please try again later.';
                    });
                    return NavigationActionPolicy.CANCEL;
                  }

                  if (_isSupportedSocialMediaUrl(url)) {
                    return NavigationActionPolicy.ALLOW;
                  }
                  if (url.startsWith('http') || url.startsWith('https')) {
                    return NavigationActionPolicy.ALLOW;
                  }

                  debugPrint('Blocked unsupported URL scheme: $url');
                  setState(() {
                    _hasError = true;
                    _errorMessage = 'Unsupported URL scheme detected.';
                  });
                  return NavigationActionPolicy.CANCEL;
                },
                onReceivedError: (controller, request, error) {
                  debugPrint(
                    'WebView error: ${error.description} for URL: ${request.url}',
                  );
                  _loadedUrls.clear();
                  setState(() {
                    _hasError = true;
                    _errorMessage =
                        'Failed to load page: ${error.description}.';
                  });
                },
                onConsoleMessage: (controller, consoleMessage) {
                  debugPrint('WebView console: ${consoleMessage.message}');
                },
              ),
            if (_progress < 1.0 && !_hasError)
              LinearProgressIndicator(
                value: _progress,
                color: AppColors.goldColor,
              ),
          ],
        ),
      ),
    );
  }

  String _getFallbackUrl(String url) {
    if (url.contains('instagram.com') || url.startsWith('ig://')) {
      return 'https://m.instagram.com';
    } else if (url.contains('youtube.com') || url.startsWith('youtube://')) {
      return 'https://m.youtube.com';
    } else if (url.contains('twitter.com') || url.startsWith('twitter://')) {
      return 'https://mobile.twitter.com';
    } else if (url.contains('tiktok.com') || url.startsWith('tiktok://')) {
      return 'https://www.tiktok.com';
    }
    return widget.url;
  }

  bool _isSupportedSocialMediaUrl(String url) {
    return url.contains('m.instagram.com') ||
        url.contains('instagram.com') ||
        url.contains('m.youtube.com') ||
        url.contains('youtube.com') ||
        url.contains('mobile.twitter.com') ||
        url.contains('twitter.com') ||
        url.contains('tiktok.com');
  }
}
