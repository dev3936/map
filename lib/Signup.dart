import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:map/Home.dart';
import 'package:page_transition/page_transition.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Signup extends StatefulWidget{
  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override

  bool special = true;
  bool repeat = true;


  StreamController<bool> sp = StreamController<bool>.broadcast();
  StreamController<bool> rp = StreamController<bool>.broadcast();

  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

    return   Scaffold(
      resizeToAvoidBottomInset: true,
    body: SingleChildScrollView(
      child: Container(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
      
            SizedBox(height: h*.10,),
      
            Text(  "Create Account", style: TextStyle(
                fontSize: h*.035,
                color : Colors.black,
                fontWeight: FontWeight.bold
      
            )),
            SizedBox(height: h*.00,),
            Text(  "Sign Up", style: TextStyle(
              fontSize: h*.022,
              color : Colors.black,
      
            )),
            SizedBox(height: h*.08,),
            SizedBox(
              width: w*.92,
              child: TextField(
      
                enabled: true,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email,color: Colors.black26,),
                    label: Text("Email",style: TextStyle(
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
            SizedBox(height: h*.02,),
            SizedBox(
              width: w*.92,
              child: StreamBuilder<bool>(
                stream: sp.stream,
                initialData: true,
                builder: (context, snapshot) {

                  bool hide = snapshot.data!;

                  return TextField(
                    obscureText: hide,
controller: TextEditingController(),
                    decoration: InputDecoration(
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

                        ),
                      prefixIcon: Icon(Icons.lock,color: Colors.black26),

                      suffixIcon: IconButton(

                        onPressed: () {

                          sp.sink.add(!hide);

                        },

                        icon: Icon(
                          hide
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),

                      ),

                      label: Text("Special characters"),

                      border: OutlineInputBorder(),
                    ),
                  );
                },
              )
            ),
            SizedBox(height: h*.02,),
            SizedBox(
              width: w*.92,
              child: StreamBuilder<bool>(
                stream: rp.stream,
                initialData: true,
                builder: (context, snapshot) {

                  bool hide = snapshot.data!;

                  return TextField(
                    obscureText: hide,

                    decoration: InputDecoration(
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

                        ),
                      prefixIcon: Icon(Icons.lock,color: Colors.black26),

                      suffixIcon: IconButton(

                        onPressed: () {

                          sp.sink.add(!hide);

                        },

                        icon: Icon(
                          hide
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),

                      ),

                      label: Text("Special characters"),

                      border: OutlineInputBorder(),
                    ),
                  );
                },
              ),
            ),
      
            SizedBox(height: h*.02,),
            SizedBox(
              width: w*.92,
              child: TextField(
                keyboardType: TextInputType.number,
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
            SizedBox(height: h*.05,),
            SizedBox(
              height: h*.08,
              width: w*.92,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff1a9eb7)
                  ),
                  onPressed: (){
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Signup")));
      
                  }, child: Text("NEXT",style: TextStyle(color: Colors.white,fontSize: h*.02),)),
            ),
            SizedBox(height: h*.05,),
            Text(  "Or continue with", style: TextStyle(
              fontSize: h*.015,
              color : Colors.black,
      
            )),
            SizedBox(height: h*.035,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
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
      
                      Image.asset("Images/apple.png",height: h*.03,),
                      SizedBox(height: h*.0025,),
                      Text("Apple")
                    ],
                  )),
                ),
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
      
                      onPressed: (){
                        googleSignup();
                      }, child: Column(
                    children: [
                      SizedBox(height: h*.012,),
      
                      Image.asset("Images/Google.png",height: h*.03,),
                      SizedBox(height: h*.0025,),
                      Text("Google")
                    ],
                  )),
                ),
      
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
                      Text("Facebook")
                    ],
                  )),
                ),
      
      
      
              ],
            ),
      
          ],
        ),
      ),
    ),
  );
  }

  Future<void> googleSignup() async {

    try {


      GoogleSignInAccount? account =
      await GoogleSignIn().signIn();

      if (account == null) {
        return;
      }

      GoogleSignInAuthentication auth =
      await account.authentication;


      AuthCredential credential =
      GoogleAuthProvider.credential(

        accessToken: auth.accessToken,
        idToken: auth.idToken,

      );


      UserCredential userCredential =
      await FirebaseAuth.instance
          .signInWithCredential(credential);

      /// user data
      String name =
          userCredential.user?.displayName ?? "";

      String email =
          userCredential.user?.email ?? "";

      print(name);
      print(email);
      await saveUserToFirestore(

        name: name,
        email: email,


      );


      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text("Welcome $name"),
        ),

      );

      var instance =await SharedPreferences.getInstance();
instance.setString("username", email);
next();

    }

    catch (e) {

      print(e);

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text("Google Signin Error"),
        ),

      );

    }

  }



  Future<void> saveUserToFirestore({


    required String name,
    required String email,


  }) async {

    await FirebaseFirestore.instance
        .collection("users")
        .doc(email)
        .set({

      "name": name,
      "email": email,

      "provider": "google",

      "createdAt":
      FieldValue.serverTimestamp(),

    }, SetOptions(merge: true));

  }

  void next() {

    Timer(
      Duration(microseconds: 500),
          () {
        Navigator.pushReplacement(
          context,
          PageTransition(
            type: PageTransitionType.rightToLeft,
            child: Home(),
            duration: Duration(milliseconds: 400),
          ),

        );

      },

    );

  }
}
