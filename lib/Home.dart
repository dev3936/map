import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shimmer/shimmer.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:local_auth/local_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:map/Shareprefrances.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:map/AllScreen.dart';


class Home extends StatefulWidget{
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin{
  @override
  late final TabController _tabController;
  bool sreen = false;


  final GlobalKey<ScaffoldState> scaffoldKey =
  GlobalKey<ScaffoldState>();
  Map<dynamic, dynamic> usernamedata = {};

  void initState() {
    super.initState();
    getusername();
    _tabController = TabController(length: 5, vsync: this);
Timer(
  Duration(seconds: 3),(){
  sreen = false;
  setState(() {

  });
}
);

  }
  @override

  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

    return sreen ? Scaffold(
        key: scaffoldKey,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          leadingWidth: h*.05,
          title: Image.asset("Images/splash.png",height: h*.1,fit: BoxFit.cover,),
          actions: [
            Image.asset("Images/search.png",height:  h*.023,),
            SizedBox(width: w*.07,),
            Image.asset("Images/Scan.png",height:  h*.023,),
            SizedBox(width: w*.06,),
          ],

        ),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(child: CircleAvatar(child: Icon(Icons.person,size: h*.1,),))
              ,ListTile()
            ],
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Padding(
                      padding: EdgeInsets.fromLTRB(h*.02, h*.04, 0, 0),
                      child: Text(
                        "Hi, ${usernamedata["name"]}",
                        style: TextStyle(fontSize: h*.02),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.fromLTRB(h*.02, h*.02, 0, 0),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                            maxWidth: h*.4
                        ),
                        child: Text(
                          "What are you looking for today?",
                          style: TextStyle(
                            fontSize: h*.030,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: h*0.02,),
                    CarouselSlider(
                      options: CarouselOptions(
                        height: h*.25,
                        viewportFraction: 1, // fix
                        autoPlay: true,
                      ),
                      items: [
                        Image.asset("Images/offer1.png"),
                        Image.asset("Images/offer2.png"),
                        Image.asset("Images/offer3.png"),
                      ],
                    ),

                    TabBar(
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.black,
                      controller: _tabController,
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      indicatorColor: Colors.orange,
                      tabs: [
                        Tab(child: Text("Recommended",style: TextStyle(fontWeight: FontWeight.w900),),),
                        Tab(child: Text("Cell Phone",style: TextStyle(fontWeight: FontWeight.w900),),),
                        Tab(child: Text("Car Products",style: TextStyle(fontWeight: FontWeight.w900),),),
                        Tab(child: Text("Departmental Store",style: TextStyle(fontWeight: FontWeight.w900),),),
                        Tab(child: Text("Other",style: TextStyle(fontWeight: FontWeight.w900),),),


                      ],
                    ),

                    SizedBox(
                      height: h*.6,
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          Allscreen().Screen1(),
                          Text("Dev2"),
                          Text("Dev3"),
                          Text("Dev4"),
                          Text("Dev5"),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            ),

          ],
        )

    ): Scaffold(

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,

        title: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            height: h*.04,
            width: w*.25,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ),

        actions: [

          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              height: h*.025,
              width: h*.025,
              margin: EdgeInsets.only(right: w*.05),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),

          Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Container(
              height: h*.025,
              width: h*.025,
              margin: EdgeInsets.only(right: w*.05),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            SizedBox(height: h*.03),

            /// Hi text
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w*.05),
              child: Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  height: h*.02,
                  width: w*.3,
                  color: Colors.white,
                ),
              ),
            ),


            SizedBox(height: h*.015),

            /// heading text
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w*.05),
              child: Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  height: h*.035,
                  width: w*.6,
                  color: Colors.white,
                ),
              ),
            ),


            SizedBox(height: h*.03),

            /// banner
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w*.05),
              child: Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  height: h*.25,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),


            SizedBox(height: h*.03),

            /// tabs
            SizedBox(
              height: h*.05,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (_,i){

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),

                    child: Shimmer.fromColors(
                      baseColor: Colors.grey.shade300,
                      highlightColor: Colors.grey.shade100,

                      child: Container(
                        height: h*.04,
                        width: w*.25,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),

                    ),
                  );

                },
              ),
            ),


            SizedBox(height: h*.03),

            /// list items
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 6,
              itemBuilder: (_,i){

                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w*.05,
                    vertical: 8,
                  ),

                  child: Shimmer.fromColors(

                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,

                    child: Container(
                      height: h*.14,
                      width: double.infinity,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),

                    ),

                  ),

                );

              },
            ),

          ],
        ),
      ),

    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getusername() async {
    var instance =await SharedPreferences.getInstance();
    Shareprefrances.userid=  instance.getString("username");
    getUserData(Shareprefrances.userid.toString());
  }


  Future getUserData(String userId) async {
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (snapshot.exists) {
        Map<dynamic,dynamic> data = snapshot.data() as Map<dynamic,dynamic>;
        setState(() {
          usernamedata = data;
        });
        print(data);
        return data;
      } else {
        print("User not found");
        return null;
      }
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }



}