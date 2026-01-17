import 'package:dio/dio.dart';

import '../Models/AuthModel.dart' show Auth;

class AuthServies
{
    static Dio dio = Dio();
    static Future<Auth> SignUp({required String name,required String phoneNumber,required String email,required String password})async
    {
      Response response = await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
      data:
          {
            "name" : name,
            "email" : email,
            "phoneNumber":phoneNumber,
            "password":password
          }
      );
      return Auth.fromJson(response.data);
    }
    static Future<Auth> SignIN({required String email,required String password})async
    {
      Response response = await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SigniN",
          data:
          {

            "email" : email,
            "password":password
          }
      );
      return Auth.fromJson(response.data);
    }
}