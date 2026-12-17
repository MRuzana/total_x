import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:total_x/core/constants/spacing_constants.dart';
import 'package:total_x/core/constants/string_constants.dart';
import 'package:total_x/views/widgets/text.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: kpadding16,
            child: Center(
              child: Column(
                children: [
                  kHeight12,
                  customText(
                    text: login,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF333333),
                  ),
                  kHeight28,
                  customText(
                    text: 'Welcome\nTOTAL-X',
                    fontSize: 26,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF05609A),
                  ),
                  kHeight20,
                  Image.asset(
                    'assets/images/login.png',
                    fit: BoxFit.cover,
                  ),
                  kHeight20,
                  
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () {
                        Navigator.pushNamed(context, '/home');
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/google.png',
                              fit: BoxFit.cover,
                              width: 16,
                              height: 16,
                            ),
                            kWidth8,
                            Text(
                              continueGoogle,
                              
                              textAlign: TextAlign.center,
                              style: GoogleFonts.montserrat(
                                fontSize: 14,
                                color: const Color(0xFF000000),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  kHeight20,
                  Wrap(
                    children: [
                      customText(
                        text: terms1,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF000000),
                      ),
                      customText(
                        text: terms2,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2873F0),
                      ),
                      customText(
                        text: terms3,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF000000),
                      ),
                      customText(
                        text: terms4,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2873F0),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
