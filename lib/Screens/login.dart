import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled2/Provider/AuthProvider.dart';
import 'package:untitled2/Screens/Book.dart';
import 'package:untitled2/Screens/SignUp.dart';
import 'package:untitled2/Widgets/CustomText.dart';

class LoginPage extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> Ky = GlobalKey();
  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of(context,listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text("Login",style: TextStyle(color: Colors.white),),
        centerTitle:true,
        backgroundColor: Colors.teal,
      ),
      body: Form(
        key: Ky,
        child: Column(
          children: [
            SizedBox(height: 150,),
            Customtext(text: "Email", icon: Icons.account_circle, controller: email, func: (val){
              if(val!.isEmpty)
                return "please fill the field";
              else if(!val.contains("@"))
                return "must be in email form";
              else
                return null;
            }),
            SizedBox(height: 20,),
            Customtext(text: "Password", icon: Icons.lock, controller: password, func: (val){
              if(val!.isEmpty)
                return "please fill the field";
              else if(val.length < 6)
                return "must be at least 6";
              else
                return null;
            }),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: ()async{
              if(Ky.currentState!.validate())
              {
                  await authProvider.SignIn(email: email.text, password: password.text);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${authProvider.Model!.message}")));
                  if(authProvider.Model!.statusCode == true)
                    {
                         Navigator.push(context, MaterialPageRoute(builder: (context) => BookPage(),));
                    }
              }
            }, child: Text("Login",style: TextStyle(color: Colors.white),),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal
            ),
            ),
            SizedBox(height: 20,),
            TextButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => Signup(),));
            }, child: Text("signup"))
          ],
        ),
      ),
    );
  }
}
