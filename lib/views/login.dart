import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:total_x/controllers/auth_provider.dart';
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
                    child: Consumer<AuthProvider>(
                      builder: (context, auth, child) {
                        return Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: auth.isLoading
                                ? null
                                : () async {
                                    final success = await context
                                        .read<AuthProvider>()
                                        .signInWithGoogle();

                                    if (!context.mounted) return;

                                    if (success) {
                                      Navigator.pushReplacementNamed(
                                          context, '/home');
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              'Google Sign-In failed or cancelled'),
                                        ),
                                      );
                                    }
                                  },
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (auth.isLoading)
                                    const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  else ...[
                                    Image.asset(
                                      'assets/images/google.png',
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
                                ],
                              ),
                            ),
                          ),
                        );
                      },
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
