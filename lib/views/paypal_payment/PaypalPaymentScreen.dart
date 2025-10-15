// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:wealthy_heels/views/Widgets/CustomButton.dart';

// import '../../utils/colors.dart';

// class PaypalPaymentScreen extends StatelessWidget {
//   final String imageUrl;
//   final String itemName;
//   final String price;
//   final List<String> selectedTimes;

//   const PaypalPaymentScreen({
//     Key? key,
//     required this.imageUrl,
//     required this.itemName,
//     required this.price,
//     this.selectedTimes = const [], // ✅ Default value for optional parameter
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     // Convert price string to double for transaction
//     final double priceDouble =
//         double.tryParse(price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;

//     return Scaffold(
//       backgroundColor: AppColors.white,
//       appBar: AppBar(
//         backgroundColor: AppColors.white,
//         surfaceTintColor: AppColors.white,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
//         ),
//         title: Text(
//           'Paypal Payment',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 18.sp,
//             color: AppColors.lilacColor,
//           ),
//         ),

//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,

//           children: [
//             if (imageUrl.isNotEmpty)
//               Column(
//                 children: [
//                   Container(
//                     width: double.infinity,
//                     height: 230.h,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(16.r),
//                       border: Border.all(color: AppColors.goldColor, width: 2),
//                     ),
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: Image.network(
//                         imageUrl,
//                         fit: BoxFit.fill,

//                         width: double.infinity,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             SizedBox(height: 12),

//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Builder(
//                   builder: (context) {
//                     String label = '';
//                     String secondLine = '';

//                     if (itemName.contains(':')) {
//                       int colonIndex = itemName.indexOf(':') + 1;
//                       label = itemName.substring(0, colonIndex).trim();
//                       secondLine = itemName.substring(colonIndex).trim();
//                     } else {
//                       label = itemName;
//                     }

//                     return Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Expanded(
//                               child: Text(
//                                 label,
//                                 style: TextStyle(
//                                   fontSize: 16.sp,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                                 overflow: TextOverflow.ellipsis,
//                               ),
//                             ),
//                             Text(
//                               '\$${priceDouble.toStringAsFixed(2)}',
//                               style: TextStyle(
//                                 fontSize: 16.sp,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                         if (secondLine.isNotEmpty)
//                           Text(
//                             secondLine,
//                             style: TextStyle(
//                               fontSize: 16.sp,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             textAlign: TextAlign.start,
//                             softWrap: true,
//                           ),
//                       ],
//                     );
//                   },
//                 ),
//                 if (selectedTimes.isNotEmpty)
//                   Padding(
//                     padding: const EdgeInsets.only(top: 4.0),
//                     child: Text(
//                       'Selected Times: ${selectedTimes.join(", ")}',
//                       style: TextStyle(fontSize: 14.sp, color: Colors.grey),
//                       textAlign: TextAlign.start,
//                     ),
//                   ),
//               ],
//             ),

//             // // Right: Price (unchanged)
//             // Text(
//             //   'Price: \$${priceDouble.toStringAsFixed(2)}',
//             //   style: TextStyle(fontSize: 14.sp),
//             // ),
//             SizedBox(height: 8.h),

//             SizedBox(height: 80),

//             // ElevatedButton(
//             //   onPressed: () {
//             //     Navigator.of(context).push(MaterialPageRoute(
//             //       builder: (BuildContext context) => PaypalCheckoutView(
//             //         sandboxMode: true,
//             //         clientId:
//             //         "AUbNwdloNVEyfgfdvGXsTzBeMbHCwME5XRD_bmPiEFv-dmQ3GW_8yyII_7P0xaOUwbydD7v34tuIASxb",
//             //         secretKey:
//             //         "EBifBcEG_Qa6AWbSo_hj7qtdMYRVvwMXNGhpv0MT4nsRX6OE_-_ORa2Tsuj9aVS4m5l59PvJ1zPrDUpq",
//             //         transactions: [
//             //           {
//             //             "amount": {
//             //               "total": priceDouble.toStringAsFixed(2),
//             //               "currency": "USD",
//             //               "details": {
//             //                 "subtotal": priceDouble.toStringAsFixed(2),
//             //                 "shipping": '0',
//             //                 "shipping_discount": 0
//             //               }
//             //             },
//             //             "description": "Payment for $itemName",
//             //             "item_list": {
//             //               "items": [
//             //                 {
//             //                   "name": itemName,
//             //                   "quantity": 1,
//             //                   "price": priceDouble.toStringAsFixed(2),
//             //                   "currency": "USD"
//             //                 }
//             //               ],
//             //             }
//             //           }
//             //         ],
//             //         note: "Contact us for any questions on your order.",
//             //         onSuccess: (Map params) async {
//             //           log("Payment Success: $params");
//             //           Navigator.pop(context); // Close PaypalCheckoutView
//             //           ScaffoldMessenger.of(context).showSnackBar(
//             //             SnackBar(
//             //               content:
//             //               Text("Paid \$${priceDouble.toStringAsFixed(2)} successfully!"),
//             //             ),
//             //           );
//             //         },
//             //         onError: (error) {
//             //           log("Payment Error: $error");
//             //           Navigator.pop(context);
//             //           ScaffoldMessenger.of(context).showSnackBar(
//             //             SnackBar(
//             //               content: Text("Payment error occurred."),
//             //             ),
//             //           );
//             //         },
//             //         onCancel: () {
//             //           log("Payment cancelled");
//             //           Navigator.pop(context);
//             //           ScaffoldMessenger.of(context).showSnackBar(
//             //             SnackBar(
//             //               content: Text("Payment cancelled."),
//             //             ),
//             //           );
//             //         },
//             //       ),
//             //     ));
//             //   },
//             //   child: Text(
//             //     'Pay with Paypal',
//             //     style: TextStyle(fontSize: 18.sp),
//             //   ),
//             // ),
//             CustomButton(
//               name: 'Pay by PayPal',
//               onTap: () {
//                 Navigator.of(context).push(
//                   MaterialPageRoute(
//                     builder:
//                         (BuildContext context) => PaypalCheckoutView(
//                           sandboxMode: true,
//                           clientId:
//                               "AUbNwdloNVEyfgfdvGXsTzBeMbHCwME5XRD_bmPiEFv-dmQ3GW_8yyII_7P0xaOUwbydD7v34tuIASxb",
//                           secretKey:
//                               "EBifBcEG_Qa6AWbSo_hj7qtdMYRVvwMXNGhpv0MT4nsRX6OE_-_ORa2Tsuj9aVS4m5l59PvJ1zPrDUpq",
//                           transactions: [
//                             {
//                               "amount": {
//                                 "total": priceDouble.toStringAsFixed(2),
//                                 "currency": "USD",
//                                 "details": {
//                                   "subtotal": priceDouble.toStringAsFixed(2),
//                                   "shipping": '0',
//                                   "shipping_discount": 0,
//                                 },
//                               },
//                               "description": "Payment for $itemName",
//                               "item_list": {
//                                 "items": [
//                                   {
//                                     "name": itemName,
//                                     "quantity": 1,
//                                     "price": priceDouble.toStringAsFixed(2),
//                                     "currency": "USD",
//                                   },
//                                 ],
//                               },
//                             },
//                           ],
//                           note: "Contact us for any questions on your order.",
//                           onSuccess: (Map params) async {
//                             log("Payment Success: $params");
//                             Navigator.pop(context);
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text(
//                                   "Paid \$${priceDouble.toStringAsFixed(2)} successfully!",
//                                 ),
//                               ),
//                             );
//                           },
//                           onError: (error) {
//                             log("Payment Error: $error");
//                             Navigator.pop(context);
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(
//                                 content: Text("Payment error occurred."),
//                               ),
//                             );
//                           },
//                           onCancel: () {
//                             log("Payment cancelled");
//                             Navigator.pop(context);
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text("Payment cancelled.")),
//                             );
//                           },
//                         ),
//                   ),
//                 );
//               },
//               height: 60.h,
//               width: double.infinity,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wealthy_heels/sendemail_screen.dart';
import 'package:wealthy_heels/views/Widgets/CustomButton.dart';

import '../../utils/colors.dart';

class PaypalPaymentScreen extends StatelessWidget {
  final String imageUrl;
  final String itemName;
  final String price;
  final String id;
  final String type;
  final List<String> selectedTimes;

  const PaypalPaymentScreen({
    Key? key,
    required this.imageUrl,
    required this.itemName,
    required this.type,
    required this.price,
    required this.id,
    this.selectedTimes = const [], // ✅ Default value for optional parameter
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    debugPrint(
      "oooooooooooooooooooooooooo id yai hai : ${id} 000000000000000000 ${type}",
    );
    // Convert price string to double for transaction
    final double priceDouble =
        double.tryParse(price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
        ),
        title: Text(
          'Paypal Payment',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18.sp,
            color: AppColors.lilacColor,
          ),
        ),

        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            if (imageUrl.isNotEmpty)
              Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 230.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppColors.goldColor, width: 2),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.fill,

                        width: double.infinity,
                      ),
                    ),
                  ),
                ],
              ),
            SizedBox(height: 12),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Builder(
                  builder: (context) {
                    String label = '';
                    String secondLine = '';

                    if (itemName.contains(':')) {
                      int colonIndex = itemName.indexOf(':') + 1;
                      label = itemName.substring(0, colonIndex).trim();
                      secondLine = itemName.substring(colonIndex).trim();
                    } else {
                      label = itemName;
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                label,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              '\$${priceDouble.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        if (secondLine.isNotEmpty)
                          Text(
                            secondLine,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.start,
                            softWrap: true,
                          ),
                      ],
                    );
                  },
                ),
                if (selectedTimes.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      'Selected Times: ${selectedTimes.join(", ")}',
                      style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                      textAlign: TextAlign.start,
                    ),
                  ),
              ],
            ),

            // // Right: Price (unchanged)
            // Text(
            //   'Price: \$${priceDouble.toStringAsFixed(2)}',
            //   style: TextStyle(fontSize: 14.sp),
            // ),
            SizedBox(height: 8.h),

            SizedBox(height: 80),

            // ElevatedButton(
            //   onPressed: () {
            //     Navigator.of(context).push(MaterialPageRoute(
            //       builder: (BuildContext context) => PaypalCheckoutView(
            //         sandboxMode: true,
            //         clientId:
            //         "AUbNwdloNVEyfgfdvGXsTzBeMbHCwME5XRD_bmPiEFv-dmQ3GW_8yyII_7P0xaOUwbydD7v34tuIASxb",
            //         secretKey:
            //         "EBifBcEG_Qa6AWbSo_hj7qtdMYRVvwMXNGhpv0MT4nsRX6OE_-_ORa2Tsuj9aVS4m5l59PvJ1zPrDUpq",
            //         transactions: [
            //           {
            //             "amount": {
            //               "total": priceDouble.toStringAsFixed(2),
            //               "currency": "USD",
            //               "details": {
            //                 "subtotal": priceDouble.toStringAsFixed(2),
            //                 "shipping": '0',
            //                 "shipping_discount": 0
            //               }
            //             },
            //             "description": "Payment for $itemName",
            //             "item_list": {
            //               "items": [
            //                 {
            //                   "name": itemName,
            //                   "quantity": 1,
            //                   "price": priceDouble.toStringAsFixed(2),
            //                   "currency": "USD"
            //                 }
            //               ],
            //             }
            //           }
            //         ],
            //         note: "Contact us for any questions on your order.",
            //         onSuccess: (Map params) async {
            //           log("Payment Success: $params");
            //           Navigator.pop(context); // Close PaypalCheckoutView
            //           ScaffoldMessenger.of(context).showSnackBar(
            //             SnackBar(
            //               content:
            //               Text("Paid \$${priceDouble.toStringAsFixed(2)} successfully!"),
            //             ),
            //           );
            //         },
            //         onError: (error) {
            //           log("Payment Error: $error");
            //           Navigator.pop(context);
            //           ScaffoldMessenger.of(context).showSnackBar(
            //             SnackBar(
            //               content: Text("Payment error occurred."),
            //             ),
            //           );
            //         },
            //         onCancel: () {
            //           log("Payment cancelled");
            //           Navigator.pop(context);
            //           ScaffoldMessenger.of(context).showSnackBar(
            //             SnackBar(
            //               content: Text("Payment cancelled."),
            //             ),
            //           );
            //         },
            //       ),
            //     ));
            //   },
            //   child: Text(
            //     'Pay with Paypal',
            //     style: TextStyle(fontSize: 18.sp),
            //   ),
            // ),
            CustomButton(
              name: 'Pay by PayPal',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder:
                        (BuildContext context) =>
                            SendEmailScreen(emailId: id, type: type),
                  ),
                );
                //         PaypalCheckoutView(
                //           sandboxMode: true,
                //           clientId:
                //               "AWHflePElXAEPIlw_6w8NK0JjREOyD2bchiFl0OIKBIvSz8hdy078xno7DOBVmlG6fCR3mYme_OPgb7t",
                //           secretKey:
                //               "EILAP6wzF6Nq47WjBnomxQcbzMZIm7o4iFKXiKD-xizvhkW1mYPJluRHWi_svJW6bPu4IW52QwZmA518",
                //           transactions: [
                //             {
                //               "amount": {
                //                 "total": priceDouble.toStringAsFixed(2),
                //                 "currency": "USD",
                //                 "details": {
                //                   "subtotal": priceDouble.toStringAsFixed(2),
                //                   "shipping": '0',
                //                   "shipping_discount": 0,
                //                 },
                //               },
                //               "description": "Payment for $itemName",
                //               "item_list": {
                //                 "items": [
                //                   {
                //                     "name": itemName,
                //                     "quantity": 1,
                //                     "price": priceDouble.toStringAsFixed(2),
                //                     "currency": "USD",
                //                   },
                //                 ],
                //               },
                //             },
                //           ],
                //           note: "Contact us for any questions on your order.",
                //           onSuccess: (Map params) async {
                //             log("Payment Success: $params");
                //             Navigator.pop(context);
                //             ScaffoldMessenger.of(context).showSnackBar(
                //               SnackBar(
                //                 content: Text(
                //                   "Paid \$${priceDouble.toStringAsFixed(2)} successfully!",
                //                 ),
                //               ),
                //             );
                //           },
                //           onError: (error) {
                //             log("Payment Error: $error");
                //             Navigator.pop(context);
                //             ScaffoldMessenger.of(context).showSnackBar(
                //               SnackBar(
                //                 content: Text("Payment error occurred."),
                //               ),
                //             );
                //           },
                //           onCancel: () {
                //             log("Payment cancelled");
                //             Navigator.pop(context);
                //             ScaffoldMessenger.of(context).showSnackBar(
                //               SnackBar(content: Text("Payment cancelled.")),
                //             );
                //           },
                //         ),
                //   ),
                // );
              },
              height: 60.h,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}
