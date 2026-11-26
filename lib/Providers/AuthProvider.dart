import 'package:flutter/foundation.dart';
import 'package:library_project/Models/AuthModel.dart';
import 'package:library_project/Services/AuthService.dart';



class Authprovider extends ChangeNotifier {

AuthModel? signupmodel;

signUpRequestprovider(String Name,String Email,String Password,String Phone)async{

signupmodel=await AuthService.signUpRequestServic(Name, Email, Password, Phone);
}


AuthModel? loginmodel;

LoginRequestProvider(String Email,String Password)async{
  
 loginmodel= await AuthService.LoginRequestServic(Email, Password);
}

}