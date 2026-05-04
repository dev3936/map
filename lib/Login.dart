import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget{
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
  return Scaffold(
body: Container(
  width: double.infinity,
  child: Column(
crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      SizedBox(height: h*.075,),
  Padding(
    padding: EdgeInsets.fromLTRB(w*.85, 0, 0, 0),
      child: Image.asset("Images/Cross.png",height: h*.02)),
      Image.asset("Images/splash.png",height: h*0.2,),
      SizedBox(height: h*.002,),
    Text(  "Welcome back! ", style: TextStyle(
        fontSize: h*.035,
        color : Colors.black,
        fontWeight: FontWeight.bold

    )),
SizedBox(height: h*.02,),
      Text(  "Login for continue", style: TextStyle(
          fontSize: h*.018,
          color : Colors.black,

      )),
      SizedBox(height: h*.02,),
      SizedBox(
        width: w*.92,
        child: TextField(

          enabled: true,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.phone_android,color: Colors.black26,),
            label: Text("Phone Number",style: TextStyle(
                fontSize: h*.02
            ),),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  width: w*.0002
              ),
              borderRadius: BorderRadius.circular(h*.009),

            ),
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  width: w*.0002
              ),
              borderRadius: BorderRadius.circular(h*.009),

            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: w*.0002
              ),
              borderRadius: BorderRadius.circular(h*.009),

            )

          ),
        ),
      ),
      SizedBox(height: h*0.05,),
      SizedBox(
        height: h*.08,
        width: w*.92,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xff1a9eb7)
            ),
            onPressed: (){

        }, child: Text("GET OTP",style: TextStyle(color: Colors.white,fontSize: h*.02),)),
      ),
      SizedBox(height: h*.05,),
      Text("Or continue with",style: TextStyle(fontSize: h*0.015),),
      SizedBox(height: h*.04,),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
    SizedBox(
      height: w*.2,
      width: w*0.3,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(h*.02)
            )
          ),

          onPressed: (){}, child: Column(
        children: [
          SizedBox(height: h*.012,),

      Image.asset("Images/Google.png",height: h*.03,),
          SizedBox(height: h*.0025,),
          Text("Google")
        ],
      )),
    ),
          SizedBox(width: w*.1,),
          SizedBox(
            height: w*.2,
            width: w*0.3,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(h*.02)
                    )
                ),

                onPressed: (){}, child: Column(
              children: [
                SizedBox(height: h*.012,),

                Image.asset("Images/facebook.png",height: h*.03,),
                SizedBox(height: h*.0025,),
                Text("Google")
              ],
            )),
          ),

        ],
      ),
      SizedBox(height: h*.08,),
RichText(
    text: TextSpan(
  children: [
    TextSpan(
      text: "Don't have any account? ",
      style: TextStyle(color: Colors.black26,fontSize:h*.015 ),


    ),
    TextSpan(
      text: "SIGN UP",
      style: TextStyle(
        fontSize: h*.02,
          decoration: TextDecoration.underline,
        color: Color(0xff1a9eb7)
      )
    )
  ]
))
    ],
  ),
),
  );
  }
}