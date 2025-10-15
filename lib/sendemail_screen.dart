// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:wealthy_heels/views/paypal_payment/controller/send_email.dart';

// class SendEmailScreen extends StatelessWidget {
//   final String emailId;
//   final String type; // you can pass this ID from previous screen
//   const SendEmailScreen({super.key, required this.emailId, required this.type});

//   @override
//   Widget build(BuildContext context) {
//     debugPrint("your id is this :${emailId} and the type is ${type}");
//     return ChangeNotifierProvider(
//       create: (_) => EmailProvider(),
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text("Send Email"),
//           backgroundColor: Colors.deepPurple,
//         ),
//         body: Consumer<EmailProvider>(
//           builder: (context, provider, child) {
//             return Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   /// --- LOADING STATE ---
//                   if (provider.isLoading)
//                     const Center(child: CircularProgressIndicator())
//                   /// --- SUCCESS STATE ---
//                   else if (provider.emailResponse != null)
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.check_circle, color: Colors.green, size: 70),
//                         const SizedBox(height: 12),
//                         Text(
//                           "Email Sent Successfully!",
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           "Response: ${provider.emailResponse!.responseText}",
//                           textAlign: TextAlign.center,
//                         ),
//                         const SizedBox(height: 20),
//                         ElevatedButton(
//                           onPressed: () {
//                             // Clear the response to reset the screen
//                             provider.sendEmail(id: emailId);
//                           },
//                           child: const Text("Send Again"),
//                         ),
//                       ],
//                     )
//                   /// --- ERROR STATE ---
//                   else if (provider.errorMessage != null)
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.error, color: Colors.red, size: 70),
//                         const SizedBox(height: 12),
//                         Text(
//                           "Failed to Send Email",
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           provider.errorMessage!,
//                           textAlign: TextAlign.center,
//                         ),
//                         const SizedBox(height: 20),
//                         ElevatedButton(
//                           onPressed: () {
//                             provider.sendEmail(id: emailId);
//                           },
//                           child: const Text("Retry"),
//                         ),
//                       ],
//                     )
//                   /// --- INITIAL STATE ---
//                   else
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text(
//                           "Press the button to send an email.",
//                           style: TextStyle(fontSize: 16),
//                           textAlign: TextAlign.center,
//                         ),
//                         const SizedBox(height: 20),
//                         ElevatedButton(
//                           onPressed: () {
//                             provider.sendEmail(id: emailId);
//                           },
//                           child: const Text("Send Email"),
//                         ),
//                       ],
//                     ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthy_heels/views/paypal_payment/controller/send_email.dart';

class SendEmailScreen extends StatelessWidget {
  final String emailId;
  final String type; // passed from previous screen

  const SendEmailScreen({super.key, required this.emailId, required this.type});

  @override
  Widget build(BuildContext context) {
    debugPrint("Your ID is: $emailId and the type is: $type");

    return ChangeNotifierProvider(
      create: (_) => EmailProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Send Email"),
          backgroundColor: Colors.deepPurple,
        ),
        body: Consumer<EmailProvider>(
          builder: (context, provider, child) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- LOADING STATE ---
                  if (provider.isLoading)
                    const Center(child: CircularProgressIndicator())
                  // --- SUCCESS STATE ---
                  else if (provider.emailResponse != null)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 70,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "Email Sent Successfully!",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Response: ${provider.emailResponse!.responseText}",
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            // ✅ Must include type here
                            provider.sendEmail(id: emailId, type: type);
                          },
                          child: const Text("Send Again"),
                        ),
                      ],
                    )
                  // --- ERROR STATE ---
                  else if (provider.errorMessage != null)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error, color: Colors.red, size: 70),
                        const SizedBox(height: 12),
                        const Text(
                          "Failed to Send Email",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          provider.errorMessage!,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            // ✅ Include type here too
                            provider.sendEmail(id: emailId, type: type);
                          },
                          child: const Text("Retry"),
                        ),
                      ],
                    )
                  // --- INITIAL STATE ---
                  else
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Press the button to send an email.",
                          style: TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            // ✅ Include type here as well
                            provider.sendEmail(id: emailId, type: type);
                          },
                          child: const Text("Send Email"),
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
