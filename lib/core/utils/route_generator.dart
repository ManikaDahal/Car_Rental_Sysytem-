

import 'package:car_rental_flutter/carDetails.dart';
import 'package:car_rental_flutter/core/utils/route_const.dart';
import 'package:car_rental_flutter/enterotp.dart';
import 'package:car_rental_flutter/forgot_password.dart';
import 'package:car_rental_flutter/get_started.dart';
import 'package:car_rental_flutter/homepage.dart';
import 'package:car_rental_flutter/login.dart';
// import 'package:car_rental_flutter/homepage.dart';
// import 'package:car_rental_flutter/newPassword.dart';
// import 'package:car_rental_flutter/register_page.dart';
import 'package:car_rental_flutter/signup.dart';
// import 'package:car_rental_flutter/verifyAccount.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static navigateToPage(BuildContext context, String route,
      {dynamic arguments}) {
    Navigator.push(context,
        generateRoute(RouteSettings(name: route, arguments: arguments)));
  }

  static navigateToPageWithoutStack(BuildContext context, String route,
      {dynamic arguments}) {
    Navigator.pushAndRemoveUntil(
        context,
        generateRoute(RouteSettings(name: route, arguments: arguments)),
        (route) => false);
  }

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.enterOtpRoute:
        return MaterialPageRoute(builder: (_) => const  EnterOtp());
      case Routes.getStartedRoute:
        return MaterialPageRoute(builder: (_) => const GetStarted());
      case Routes.buttomNavbarRoute:
      case Routes.loginRoute:
        return MaterialPageRoute(builder: (_) =>  Login());
        case Routes.signupRoute:
        return MaterialPageRoute(builder: (_) =>  Signup());
        //  case Routes.OnboardingRoute:
        // return MaterialPageRoute(builder: (_) =>  Registerpage());
        //  case Routes.forget_passwordRoute:
        //   return MaterialPageRoute(builder: (_) =>  Verifyaccount());
        //  case Routes.verifyaccRoute:
        //   return MaterialPageRoute(builder: (_) => Newpassword());
         case Routes.forgotPasswordRoute:
         return MaterialPageRoute(builder: (_) =>  ForgotPassword());
          case Routes.homepageRoute:
          //  print("Navigating to Homepage...");
       // return MaterialPageRoute(builder: (_) =>  Home());
         case Routes.cardetailsRoute:
      return MaterialPageRoute(builder: (_) => const Cardetails());
          
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(
                  body: Center(
                      child: Text('No route defined for ${settings.name}')),
                ));
    }
  }
}
