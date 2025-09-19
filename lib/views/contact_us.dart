import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:wealthy_heels/views/Widgets/CustomButton.dart';
import 'package:wealthy_heels/views/Widgets/custom_textfield.dart';

import '../utils/colors.dart';

class ContactUs extends StatefulWidget {
  ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController firstNameController = TextEditingController();

  final TextEditingController lastNameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController matterController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Get.back();
          },
        ),
        title: Text("Contact Us", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.borderColor)),
        centerTitle: true,
        actions: [

        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text("Reach Out Us", style: TextStyle(fontSize: 14.sp, color: AppColors.borderColor, fontWeight: FontWeight.bold),),


              Text("Office address: When you land on a sample web page or open an email", style: TextStyle(fontSize: 12.sp), ),

              Row(
                children: [
                  Text("Phone: +1 32235465  ...", style: TextStyle(fontSize: 12.sp),),
                  Spacer(),

                  Text("Email: info@wealthyheels.com", style: TextStyle(fontSize: 12.sp))
                ],
              ),


              Text("Website: www.wealthyheels.com"),
              SizedBox(height: 20.h,),


              Text("Fill the form our representative will contact you", style: TextStyle(fontSize: 12.sp, color: AppColors.borderColor, fontWeight: FontWeight.bold),),


              SizedBox(height: 60.h,),

              CustomTextField(name: 'First Name', controller: firstNameController,),
              SizedBox(height: 10.h,),
              CustomTextField(name: 'Last Name', controller: lastNameController,),
              SizedBox(height: 10.h,),
              CustomTextField(name: 'Email/Phone', controller: emailController,),
              SizedBox(height: 10.h,),


              SizedBox(
                  height: 185.h,
                  width: double.infinity,
                  child: CustomTextField(name: 'Matter', controller: matterController,)),

              SizedBox(height: 20.h,),

              Align(
                alignment: Alignment.bottomRight,
                child: CustomButton(name: 'Send Now', onTap: (){

                }, height: 40.h, width: 110.w),
              ),

              SizedBox(height: 40.h,),




            ],
          ),
        ),
      ),


    );
  }
}
