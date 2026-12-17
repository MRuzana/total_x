import 'package:flutter/material.dart';
import 'package:total_x/core/constants/spacing_constants.dart';
import 'package:total_x/views/widgets/button_small.dart';
import 'package:total_x/views/widgets/text.dart';
import 'package:total_x/views/widgets/text_field.dart';

class AddUserScreen extends StatelessWidget {
  const AddUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText(
          text: 'Add a NewUser',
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
                  child: Image(
                    image: AssetImage('assets/images/userIcon.png'),
                    width: 120,
                    height: 120,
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
                      buttonPressed: (){}
                    ),
                    kWidth8,
                    buttonSmall(
                      buttonText: 'SAVE', 
                      color: Color(0xFF1782FF),
                      buttonPressed: (){}
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}