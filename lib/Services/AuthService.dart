import 'package:dio/dio.dart';
import 'package:library_project/Models/AuthModel.dart';


class  AuthService{

static  Dio dio =Dio(); 
static Future<AuthModel> signUpRequestServic(String Name,String Email,String Password,String Phone)async{

  try{

    Response response =await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
  data: {
    "Name":Name,
    "Email":Email,
    "Phone":Phone,
    "Password":Password
  });
  return AuthModel.fromJson(response.data);
  }on DioException catch(dioErorrMessage){
    throw Exception(dioErorrMessage);

  }catch(ErorrMesage){
    throw Exception(ErorrMesage);
  }
}

static Future<AuthModel> LoginRequestServic(String Email,String Password)async{

  try{

    Response response =await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
  data: {
    
    "Email":Email,
   
    "Password":Password
  });
  return AuthModel.fromJson(response.data);
  }on DioException catch(dioErorrMessage){
    throw Exception(dioErorrMessage);

  }catch(ErorrMesage){
    throw Exception(ErorrMesage);
  }
}

}