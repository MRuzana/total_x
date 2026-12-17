import 'dart:io';

import 'package:flutter/material.dart';
import 'package:total_x/core/constants/spacing_constants.dart';
import 'package:total_x/views/widgets/button_small.dart';
import 'package:total_x/views/widgets/profile_image.dart';
import 'package:total_x/views/widgets/text.dart';
import 'package:total_x/views/widgets/text_field.dart';

class AddUserScreen extends StatefulWidget {
  const AddUserScreen({super.key});

  @override
  State<AddUserScreen> createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  File? selectedImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText(
          text: 'Add a New User',
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF000000),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                kHeight24,
                Center(
                  child: GestureDetector(
                    onTap: () async {
                      final pickedFile = await showImageSourceDialog(context);

                      if (pickedFile != null) {
                        setState(() {
                          selectedImage = File(pickedFile.path);
                        });
                      }
                    },
                    child: ClipOval(
                      child: selectedImage != null
                          ? Image.file(
                              selectedImage!,
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              'assets/images/userIcon.png',
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                ),
                kHeight24,
                customText(
                  text: 'Name',
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF333333),
                ),
                kHeight5,
                textField(
                  controller: TextEditingController(),
                  keyboardType: TextInputType.text,
                  labelText: 'Name',
                  validator: null,
                  autovalidateMode: AutovalidateMode.disabled,
                ),
                kHeight24,
                customText(
                  text: 'Age',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF333333),
                ),
                kHeight5,
                textField(
                  controller: TextEditingController(),
                  keyboardType: TextInputType.number,
                  labelText: 'Age',
                  validator: null,
                  autovalidateMode: AutovalidateMode.disabled,
                ),
                kHeight35,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    buttonSmall(
                        buttonText: 'CANCEL',
                        color: Color(0xFFCCCCCC),
                        buttonPressed: () {}),
                    kWidth8,
                    buttonSmall(
                        buttonText: 'SAVE',
                        color: Color(0xFF1782FF),
                        buttonPressed: () {}),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // void _handleImageTap(BuildContext context) async {
  //   final pickedFile = await showImageSourceDialog(context);
  //   if (pickedFile != null) {
  //     // Handle the selected image file here
  //     print('Selected image path: ${pickedFile.path}');
  //   }
  // }
}
