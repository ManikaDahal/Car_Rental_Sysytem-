
import 'package:car_rental_flutter/core/route_generator.dart';
import 'package:car_rental_flutter/core/utils/color_utils.dart';
import 'package:car_rental_flutter/core/utils/route_const.dart';
import 'package:car_rental_flutter/core/utils/string_utils.dart';
import 'package:car_rental_flutter/widgets/custom_elevatedButton.dart';
import 'package:car_rental_flutter/widgets/custom_inkwell.dart';
import 'package:car_rental_flutter/widgets/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class EnterOtp extends StatefulWidget {
  const EnterOtp({super.key});

  @override
  State<EnterOtp> createState() => _EnterOtpState();
}

class _EnterOtpState extends State<EnterOtp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                    backgroundColor: greyColor,
                    child: IconButton(onPressed: (){
                       RouteGenerator.navigateToPage(
                                context, Routes.forgotPasswordRoute);
                    }, icon:Icon(Icons.arrow_back)),
                  ),
                  
              SizedBox(height: 20),
              Center(
                child: CustomText(
                  data: verifyAccountStr,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              PinCodeTextField(
                showCursor: true,
                cursorColor: primaryColor,
                appContext: context,
                length: 4,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8), // Slightly circular
                  fieldHeight: 50,
                  fieldWidth: 40,
                  activeColor:blackColor,// Active pin (current pin) border color
                  inactiveColor: blackColor, // Inactive pins border color
                  selectedColor:
                      primaryColor, // Color when pin is selected (focused)
                  // activeFillColor: Colors.white, // Fill color for the active pin
                  // inactiveFillColor: Colors.white, // Fill color for the inactive pins
                  // selectedFillColor: Colors.white, // Fill color when the pin is selected
                ),
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(data: didntReceiveOtpStr,
                  fontSize: 15,),
                  CustomInkwell(
                    child: CustomText(
                      fontSize: 20,
                      data: resendOtpStr,
                      color: primaryColor,
                    ),
                    onTap: () {
                      
                    },
                    // onTap: () async {
                    //   // Resend OTP logic here
                    //   if (await EmailOTP.sendOTP(
                    //     email: widget.email,
                    //   )) {
                    //     DisplaySnackbar.show(
                    //         context, "OTP resent to ${widget.email}");
                    //   } else {
                    //     DisplaySnackbar.show(
                    //         context, "Failed to resend OTP to ${widget.email}");
                    //   }
                    // },
                  )
                ],
              ),
               SizedBox(height: 10,),
               CustomElevatedbutton(onPressed: (){}, 
               child: CustomText(data: verifyOtpStr),)
            ],
          ),
        ),
      ),
    );
  }
}