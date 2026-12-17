  import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:total_x/views/widgets/button_small.dart';
import 'package:total_x/views/widgets/text.dart';

Future<XFile?> showImageSourceDialog(BuildContext parentContext) {
  return showDialog<XFile?>(
    context: parentContext,
    builder: (BuildContext dialogContext) {   // this context is ONLY for dialog UI
      return AlertDialog(
        title: customText(
          text: 'Select Image Source',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF000000)),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              buttonSmall(
                color: Color(0xFF1782FF),
                buttonText: 'Gallery',
                buttonPressed: () async {
                  final img = await _pickAndUploadImage(parentContext, ImageSource.gallery);
                  Navigator.pop(dialogContext, img);  // CLOSE DIALOG properly
                },
              ),
              buttonSmall(
                color: Color(0xFF1782FF),
                buttonText: 'Camera',
                buttonPressed: () async {
                  final img = await _pickAndUploadImage(parentContext, ImageSource.camera);
                  Navigator.pop(dialogContext, img);  // CLOSE DIALOG properly
                },
              ),
            ],
          ),
        ],
      );
    },
  );
}

  Future<XFile?> _pickAndUploadImage(
    BuildContext context, ImageSource source) async {
  final picker = ImagePicker();
  final pickedFile = await picker.pickImage(source: source);
  print('gpay image : ${pickedFile?.path}');

  if (pickedFile == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("No image selected")),
    );
    return null;
  }

  return pickedFile; 
}