import 'package:car_rental_flutter/core/route_generator.dart';
import 'package:car_rental_flutter/core/utils/color_utils.dart';
import 'package:car_rental_flutter/core/utils/route_const.dart';
import 'package:car_rental_flutter/core/utils/string_utils.dart';
import 'package:car_rental_flutter/widgets/custom_elevatedButton.dart';
import 'package:car_rental_flutter/widgets/custom_inkwell.dart';
import 'package:car_rental_flutter/widgets/custom_text.dart';
import 'package:car_rental_flutter/widgets/custom_textformfield.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Newpassword extends StatefulWidget {
  const Newpassword({super.key});

  @override
  State<Newpassword> createState() => _NewpasswordState();
}

class _NewpasswordState extends State<Newpassword> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController = TextEditingController();
  bool visible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                          backgroundColor: greyColor,
                          child: IconButton(onPressed: (){
                          }, icon:Icon(Icons.arrow_back)),
                        ),
                        SizedBox(height: 20),
                
                        Center(
                          child: CustomText(
                            data: newPasswordStr,
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                        SizedBox(height: 20),
                    CustomText(
                      data: passwordStr,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                    CustomTextformfield(
                      controller: _passwordController,
                      hintText: passwordPlaceStr,
                      validator:(p0) {
                        if(p0==null||p0.isEmpty){
                          return validatePasswordStr;
                        }
                        return null;
                      },
                      obscureText: visible ? true : false,
                      suffixIcon: IconButton(
                        color: primaryColor,
                        onPressed: () {
                          setState(() {
                            visible = !visible;
                          });
                        },
                        icon:
                            visible
                                ? Icon(Icons.visibility_off_outlined)
                                : Icon(Icons.visibility_outlined),
                      ),
                    ),
                    CustomText(
                      data: confirmPasswordStr,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                    CustomTextformfield(
                      controller: _confirmpasswordController,
                      hintText: passwordPlaceStr,
                      validator:(p0) {
                        if(p0==null||p0.isEmpty){
                          return validateConfirmPasswordStr;
                        }
                        return null;
                      },
                      obscureText: visible ? true : false,
                      suffixIcon: IconButton(
                        color: primaryColor,
                        onPressed: () {
                          setState(() {
                            visible = !visible;
                          });
                        },
                        icon:
                            visible
                                ? Icon(Icons.visibility_off_outlined)
                                : Icon(Icons.visibility_outlined),
                      ),
                    ),
                     SizedBox(height: 20),
               CustomElevatedbutton(onPressed: (){}, child: CustomText(data:resetPasswordStr ))
                
                    
                    
            
                        ],
                        
            ),
          ),
        ),
      ),

    );
}
}