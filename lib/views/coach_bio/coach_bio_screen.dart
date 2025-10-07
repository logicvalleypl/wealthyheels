import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wealthy_heels/utils/colors.dart';
import 'package:wealthy_heels/views/Widgets/CustomButton.dart';
import '../../utils/images.dart';
import '../book_consultant/consultant.dart';
import '../book_consultant/get_appointment.dart';

class CoachBioScreen extends StatefulWidget {
  @override
  State<CoachBioScreen> createState() => _CoachBioScreenState();
}

class _CoachBioScreenState extends State<CoachBioScreen> {
  final String coachName = "Dolapo Sanusi-Ola";
  final String coachTitle = "Certified Life Coach";
  final String coachBio = '''Dolapo Sanusi-Ola, MBA, MSc, FCMA, CGMA
Founder | Wealth Strategist | CFO | Faith-Driven Entrepreneur
Dolapo Sanusi-Ola is a passionate wealth advocate, purpose-driven entrepreneur, and the visionary founder behind Wealthy Heels—a bold platform dedicated to equipping women with the tools, mindset, and confidence to build generational wealth. With a deep-rooted commitment to faith and financial literacy, Dolapo empowers women to break barriers, invest wisely, and rise as influential leaders in their personal, professional, and financial lives.
With over 20 years of experience across financial services, fintech, FMCG, energy, and startups, Dolapo has built a reputation as a strategic finance leader. She currently serves as Head of Finance at a global skincare brand, where she leads financial operations, growth strategy, and investor relations.
Dolapo holds an MBA from Imperial College London and an MSc in Investment, Treasury & Banking from Dublin City University. She is a Fellow of the Chartered Institute of Management Accountants (FCMA) and a Chartered Global Management Accountant (CGMA).
She is also the founder of:
• NextGen Bosses, a youth entrepreneurship platform developing the next generation of teen CEOs
• Abidol Pharma, an innovative pharmaceutical brand
• Harmony Brew – healthy based beverage business promoting wellness through exotic tea leaves found in Africa
A proud mother of three, two of Dolapo’s children have already launched and scaled their own successful businesses—evidence of the legacy she’s building both at home and in the marketplace.
Known for her relatable teaching style and authentic leadership, Dolapo combines biblical wisdom with practical strategies to help women take charge of their money, careers, and entrepreneurial dreams. Through her podcast, mentorship programs, and interactive tools inside the Wealthy Heels app, she is building a global community of women who are walking boldly in purpose—heels on and heads high.
From corporate finance to kingdom impact, Dolapo Sanusi-Ola is raising a generation of faith-filled builders. Her life is proof that women can thrive in business, walk boldly in their God-given calling, and leave a lasting legacy.
Whether you're just starting your wealth journey or scaling new heights, Dolapo is here to remind you: You’re not just chasing success—you’re called to build it.
''';

  final List<Map<String, String>> testimonials = [
    {
      'name': 'Yulien',
      'feedback':
          '''When I started this program I lacked so much confidence in myself and my business because I lack knowledge on so many things when it comes to entrepreneurship but joining helped me know and learn so much about myself and how much my business had so much potential to become one of the greatest having a mentor who is so Intentional about you succeeding and believing in you more than you believe in yourself really helped me push more in short if you put in the work there is no doubt that you will not succeed would do it again and again …..  ''',
      'avatarUrl': '',
    },
    {
      'name': 'Busayo',
      'feedback':
          'I had very little knowledge about budgeting & finance before joining this program. But now I feel like a Finance pro. I am now well able to budget & manage my finance properly, I feel more safe & confident to invest in stocks. The financial buzz words that seem like a jargon to me , now makes more sense and simple to follow through. Thanks so much for making the financial world so plain & easy!!!',
      'avatarUrl': '',
    },
    {
      'name': 'Surefunmi',
      'feedback':
          '''Attending this mentorship class made me know that excellence in all spheres of life is possible, as a mother and wife. It opened my eyes to new realities and empowered me to do MORE. ''',
      'avatarUrl': '',
    },
    {
      'name': 'Oluwatobi',
      'feedback':
          ''' This mentorship class opened my understanding and gave me the spirit to launch and dare to do more..I am refined in my thinking, and I am super grateful for the gift of you as a leader..Impossibility is never an option.''',
      'avatarUrl': '',
    },
    {
      'name': 'Adeyinka',
      'feedback':
          ''' The coaching program exceeded my expectations. It provided me with the clarity, structure, and support I needed to reach my goals faster and the right way.
It was a real game-changer for my business journey. It helped me identify a clear market niche, set the right pricing, and understand my costs with confidence. The personalized advice and guidance gave me the feel and tools to see what other areas I can launch my business on a solid foundation. I now feel equipped, focused, and ready to do business right,not for today but in a bigger way in the near future.''',
      'avatarUrl': '',
    },
    {
      'name': 'Anu',
      'feedback': '''The coaching programme was well tailored to my needs.
I was at a place where I wanted expert advice on figuring out what my unique skillset is and trying to make sense of the many visions/ ideas I had. Within our sessions, we would address all of these areas and other areas that she thought would be of value to me. Till today, I still refer to the notes and exercises I did back then. Deciding to go ahead with the coaching sessions was one of the wisest choices I’ve made. ''',
      'avatarUrl': '',
    },

    {
      'name': 'Comfort',
      'feedback':
          '''When I started this mentoring class, I had little knowledge about investing, budgeting, or even identifying my financial fears. But as I progressed through the sessions, I began to gain clarity. I discovered where my budgeting strengths truly lie and how they could support personal goals especially completing the book I’d left unfinished for two years.

Throughout the 90-day mentorship, the weekly assignments and clear targets challenged me in the best way. They helped me stay focused and consistent, and I’m proud to say I achieved every goal I set at the beginning of the program.

Today, I’m in a much healthier place financially. I now feel equipped to make wise financial decisions, and I’m actively exploring smart investment opportunities with the goal of building generational wealth one of the core values we were taught.

I’m incredibly grateful for the impact this mentorship has had on my mindset, my financial knowledge, and my confidence. The transformation is something I can’t fully explain, but I know I’m moving forward from a place of strength and wisdom.

Thank you so much for this life changing experience.''',
      'avatarUrl': '',
    },
  ];

  File? _profileImage;
  final TextEditingController _testimonialController = TextEditingController();

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  void _submitTestimonial() {
    String text = _testimonialController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        testimonials.insert(0, {
          'name': 'You',
          'feedback': text,
          'avatarUrl': '',
        });
        _testimonialController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, color: AppColors.lilacColor),
        ),
        title: Text(
          'Coach Bio',
          style: TextStyle(
            fontSize: 18.sp,
            color: AppColors.lilacColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        foregroundColor: AppColors.black,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Coach Image
            Center(
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.goldColor, width: 2),
                    ),
                    child: ClipOval(
                      child: SizedBox(
                        height: 140.r,
                        width: 140.r,
                        child:
                            _profileImage != null
                                ? Image.file(_profileImage!, fit: BoxFit.cover)
                                : Image.asset(
                                  AppImages.consultant,
                                  fit: BoxFit.cover,
                                ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: _pickImage,
                      child: Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.lilacColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.edit,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            // Name & Title
            Center(
              child: Column(
                children: [
                  Text(
                    coachName,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    coachTitle,
                    style: TextStyle(fontSize: 14.sp, color: AppColors.black),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            // Bio
            Text(
              "About the Coach",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8.h),
            // Text(coachBio,
            //     style: TextStyle(fontSize: 14.sp, color: Colors.black87)),
            RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 14.sp, color: Colors.black87),
                children: [
                  TextSpan(
                    text: 'Dolapo Sanusi-Ola, MBA, MSc, FCMA, CGMA\n',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        'Founder | Wealth Strategist | CFO | Faith-Driven Entrepreneur\n',
                  ),
                  TextSpan(
                    text:
                        'Dolapo Sanusi-Ola is a passionate wealth advocate, purpose-driven entrepreneur, and the visionary founder behind Wealthy Heels—a bold platform dedicated to equipping women with the tools, mindset, and confidence to build generational wealth. With a deep-rooted commitment to faith and financial literacy, Dolapo empowers women to break barriers, invest wisely, and rise as influential leaders in their personal, professional, and financial lives.\n',
                  ),
                  TextSpan(
                    text:
                        'With over 20 years of experience across financial services, fintech, FMCG, energy, and startups, Dolapo has built a reputation as a strategic finance leader. She currently serves as ',
                  ),
                  TextSpan(
                    text: 'Head of Finance at a global skincare brand',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        ', where she leads financial operations, growth strategy, and investor relations.\n',
                  ),
                  TextSpan(
                    text:
                        'Dolapo holds an MBA from Imperial College London and an MSc in Investment, Treasury & Banking from Dublin City University. She is a Fellow of the Chartered Institute of Management Accountants (FCMA) and a Chartered Global Management Accountant (CGMA).\n',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: 'She is also the founder of:\n'),
                  TextSpan(
                    text: '• NextGen Bosses',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        ', a youth entrepreneurship platform developing the next generation of teen CEOs\n',
                  ),
                  TextSpan(
                    text: '• Abidol Pharma',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: ', an innovative pharmaceutical brand\n'),
                  TextSpan(text: '• Harmony Brew – '),
                  TextSpan(
                    text: 'healthy based beverage business',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text:
                        ' promoting wellness through exotic tea leaves found in Africa\n',
                  ),
                  TextSpan(
                    text:
                        'A proud mother of three, two of Dolapo’s children have already launched and scaled their own successful businesses—evidence of the legacy she’s building both at home and in the marketplace.\n'
                        'Known for her relatable teaching style and authentic leadership, Dolapo combines biblical wisdom with practical strategies to help women take charge of their money, careers, and entrepreneurial dreams. Through her podcast, mentorship programs, and interactive tools inside the Wealthy Heels app, she is building a global community of women who are walking boldly in purpose—heels on and heads high.\n'
                        'From corporate finance to kingdom impact, Dolapo Sanusi-Ola is raising a generation of faith-filled builders. Her life is proof that women can thrive in business, walk boldly in their God-given calling, and leave a lasting legacy.\n'
                        'Whether you\'re just starting your wealth journey or scaling new heights, Dolapo is here to remind you: You’re not just chasing success—you’re called to build it.',
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),

            // Testimonials Section
            Text(
              "Testimonials",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 12.h),

            SizedBox(
              height: 140.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: testimonials.length,
                separatorBuilder: (context, index) => SizedBox(width: 12.w),
                itemBuilder: (context, index) {
                  final item = testimonials[index];
                  final feedback = item['feedback'] ?? '';

                  return ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 250.w,
                      minWidth: 250.w,
                      maxHeight: 2500.h,
                      minHeight: 250.h,
                    ),
                    child: Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: AppColors.goldColor),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 20.r,
                            backgroundImage:
                                (item['avatarUrl'] != null &&
                                        item['avatarUrl']!.isNotEmpty)
                                    ? NetworkImage(item['avatarUrl']!)
                                    : AssetImage(
                                          'assets/images/default_user.png',
                                        )
                                        as ImageProvider,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'] ?? 'Anonymous',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  feedback,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    color: Colors.black87,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder:
                                          (context) => AlertDialog(
                                            title: Text(
                                              'Testimonial by ${item['name']}',
                                            ),
                                            content: SingleChildScrollView(
                                              child: Text(
                                                feedback,
                                                style: TextStyle(
                                                  color: AppColors.black,
                                                ),
                                              ),
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed:
                                                    () =>
                                                        Navigator.of(
                                                          context,
                                                        ).pop(),
                                                child: Text('Close'),
                                              ),
                                            ],
                                          ),
                                    );
                                  },
                                  child: Text(
                                    'See more',
                                    style: TextStyle(
                                      color: AppColors.lilacColor,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 40.h),

            Center(
              child: Column(
                mainAxisSize:
                    MainAxisSize.min, // so it doesn't take full height
                children: [
                  CustomButton(
                    name: "Book Session",
                    onTap: () {
                      Get.to(() => GetAppointmentScreen());
                    },
                    height: 50,
                    width: double.infinity,
                  ),
                  SizedBox(height: 20.h),
                  CustomButton(
                    name: "Book a speaking engagement",
                    onTap: () {
                      Get.to(() => GetAppointmentScreen());
                    },
                    height: 50,
                    width: double.infinity,
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),

            // // Testimonial Input
            // TextField(
            //   controller: _testimonialController,
            //   maxLines: 4,
            //   decoration: InputDecoration(
            //     hintText: "Write your testimonial here...",
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(10.r),
            //       borderSide: BorderSide(color: AppColors.goldColor, width: 1.5),
            //     ),
            //     focusedBorder: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(10.r),
            //       borderSide: BorderSide(color: AppColors.goldColor, width: 2),
            //     ),
            //     contentPadding: EdgeInsets.all(12.w),
            //   ),
            // ),
            // SizedBox(height: 12.h),

            //
            // Center(
            //   child: CustomButton(
            //     name: "Submit",
            //     onTap: _submitTestimonial,
            //     height: 40,
            //     width: 170,
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
