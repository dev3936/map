import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:map/Shopping.dart';
import 'package:page_transition/page_transition.dart';

class Payment extends StatefulWidget{
  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {

    });
  }
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

   return Scaffold(
     body: Center(
       child: Container(
         color: Color(0xff1a9eb7),
         height: double.infinity,
         width: double.infinity,
         child: Column(
           children: [
             Padding(
               padding: EdgeInsets.fromLTRB(0, h*.2, 0, 0),
               child: Image.asset("Images/payment.png",
                 fit: BoxFit.cover,
                 height: h*.3,
                 width: w*.8,
               ),
             ),
             SizedBox(height: h*.02,),
             
             Expanded(
               child: Container(
                 decoration: BoxDecoration(
                   borderRadius: BorderRadiusDirectional.only(
                       topStart: Radius.circular(h*.07),
                     topEnd: Radius.circular(h*.07),
                   )
                   ,color: Colors.white,
                 ),

                 width: double.infinity,
                 child: Column(
                   children: [
                     SizedBox(height: h*.05,),
                     Text("ONLINE PAYMENT",style: TextStyle(
                       color: Color(0xffffaf00),
                       fontSize: 23,
                       fontWeight: FontWeight.bold
                     ),),
                     SizedBox(height: h*.05,),
                     ConstrainedBox(
                       constraints: BoxConstraints(
                         maxWidth: w*.9
                       ),
                       child: Text(
                         textAlign: TextAlign.center,
                         "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pharetra quam elementum massa, viverra. Ut turpis consectetur.",style: TextStyle(
               color: Colors.black26,
                           fontSize: 18,
               
                       ),),
                     ),
               
                     SizedBox(height: h*.08),
                     Row(

                       children: [
                         SizedBox(width: w*.42,),
                         Text( "Skip>>",style: TextStyle(
                           fontSize: h*.0222,
                           fontWeight: FontWeight.bold,
                           color: Color(0xffffaf00)

                         ),),

                         SizedBox(width: w*.2,),
                         InkWell(
                             onTap: (){
                               Navigator.push(
                                 context,
                                 PageTransition(
                                   type: PageTransitionType.rightToLeft,
                                   child: Shopping(),
                                   duration: Duration(milliseconds: 500),
                                 ),

                               );
                             },
                             child: Image.asset("Images/next.png",height: h*.09,))

                       ],
                     )
               
                   ],
                 ),
               
               ),
             )
           ],
         ),
       ),
     ),
   );
  }


}