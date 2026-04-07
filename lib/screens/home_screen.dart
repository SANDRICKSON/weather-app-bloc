import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness: Brightness.dark,
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(40, 1.2 * kToolbarHeight, 40, 20),
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Stack(
            children: [
              Align(
                alignment: AlignmentDirectional(3, -0.3),
                child: Container(
                  height: 300,
                  width: 300,

                  decoration: BoxDecoration(
                    shape: .circle,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(-3, -0.3),
                child: Container(
                  height: 300,
                  width: 300,

                  decoration: BoxDecoration(
                    shape: .circle,
                    color: Color(0xFF673AB7),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0, -1.2),
                child: Container(
                  height: 300,
                  width: 600,

                  decoration: BoxDecoration(color: Colors.amber),
                ),
              ),
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(
                  decoration: BoxDecoration(color: Colors.transparent),
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      'Chiatura',
                      style: TextStyle(color: Colors.white, fontWeight: .w300),
                    ),
                    Gap(8),
                    Text(
                      'Good Morning',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: .bold,
                        fontSize: 25,
                      ),
                    ),

                    Center(
                      child: Icon(Icons.thunderstorm_outlined, size:350, color: Colors.white),
                    ),
                    Gap(30),
                    Row(
                      children: [

                        Icon(Icons.sunny,color: Colors.yellow),
                        Column(
                          children: [
                            Text('Sunrise',style: TextStyle(color: Colors.white,fontWeight: .w300),),
                            Text('5:34 PM',style: TextStyle(color: Colors.white,fontWeight: .w700),),
                          ],
                        ),
                        Gap(170),
                        Row(
                          children: [
                            Icon(Icons.nightlight_outlined,color: Colors.blueAccent),
                            Column(
                              children: [
                                Text('Sunrise',style: TextStyle(color: Colors.white,fontWeight: .w300),),
                                Text('5:34 AM',style: TextStyle(color: Colors.white,fontWeight: .w700),),
                              ],
                            ),

                          ],
                        ),
                      ],
                    ),
                    Padding(padding: EdgeInsets.symmetric(vertical: 5),
                      child: Divider(
                        color: Colors.grey,
                      ),
                    ),
                    Row(
                      children: [

                        Column(
                          children: [
                            Icon(Icons.thermostat_outlined,color: Colors.amber),
                            Text('Temp Max',style: TextStyle(color: Colors.white,fontWeight: .w300),),
                            Text('12',style: TextStyle(color: Colors.white,fontWeight: .w700),),
                          ],
                        ),
                        Gap(200),
                        Column(
                          mainAxisAlignment: .end,
                          children: [
                            Icon(Icons.thermostat_outlined,color: Colors.deepPurple),
                            Text('Temp Min',style: TextStyle(color: Colors.white,fontWeight: .w300),),
                            Text('8',style: TextStyle(color: Colors.white,fontWeight: .w700),),
                          ],
                        ),

                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
