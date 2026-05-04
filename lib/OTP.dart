import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';


class OTP extends StatefulWidget {
  @override
  State<OTP> createState() => _OTPState();
}

class _OTPState extends State<OTP> {
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

   return Scaffold(
     body: Column(

      children: [
        SizedBox(height: h*.1,),
        Padding(
          padding: EdgeInsets.fromLTRB(0, 0, h*.35, 0),
          child: CircleAvatar(
            backgroundColor: Color(0xffe9f6f8),
            child: Icon(Icons.arrow_back_ios_new,color: Color(0xff1a9eb7),),
            radius: w*.06,
          ),
        ),
        SizedBox(height: h*.05,),
        Text("OTP Verification",style: TextStyle(
          fontSize: h*.03,
          fontWeight: FontWeight.bold,

        ),),
        SizedBox(height: h*.03,),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: w*.8
          ),
          child: Text(
            textAlign: TextAlign.center,

            "Enter the verification code we just sent on your email address.",style: TextStyle(
            fontSize: h*.015,
color: Colors.black26,

            fontWeight: FontWeight.bold,

          ),),
        ),
        SizedBox(height: h*.03,),


        OtpTextField(
          fieldWidth: 50,
          fieldHeight: 55,
          borderRadius: BorderRadius.circular(h*.01),
          borderWidth:2,
          showFieldAsBox: true,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          onSubmit: (x){
           },
        ),
SizedBox(height: h*.1),
        SizedBox(
          height: h*.08,
          width: w*.92,
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff1a9eb7)
              ),
              onPressed: (){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Signup")));

              }, child: Text("Verify",style: TextStyle(color: Colors.white,fontSize: h*.02),)),
        ),
      ],
     ),
   );
  }
}