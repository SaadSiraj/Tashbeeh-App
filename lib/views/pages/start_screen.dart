import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tasbeeh_app/UiHelper/ui_widgets.dart';
import 'package:tasbeeh_app/constant/app_text.dart';
import 'package:tasbeeh_app/constant/counter_controler.dart';
import 'package:tasbeeh_app/views/pages/counter_page.dart';
import 'package:tasbeeh_app/views/pages/home_page.dart';

class StartScreen extends StatelessWidget {
  StartScreen({super.key});
  CounterControler obj1 = Get.put(CounterControler());
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
              gradient: LinearGradient(
            colors: obj1.themeColor.value
                ? [Colors.black, Colors.white]
                : [const Color.fromARGB(255, 136, 49, 18), Colors.greenAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UiWidgets.uiVerticalSpace(40),
              UiWidgets.uitext(
                  text: Apptext.bismillah,
                  ui_text_color:
                      obj1.themeColor.value ? Colors.white : Colors.black,
                  ui_text_size: 30),
              SizedBox(
                height: 40,
              ),
              Container(
                height: 100,
                width: 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: obj1.themeColor.value
                          ? [Colors.black, Colors.black]
                          : [Colors.greenAccent, Colors.brown]),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                    child: UiWidgets.uitext(
                        text: Apptext.appName,
                        ui_text_color:
                            obj1.themeColor.value ? Colors.white : Colors.black,
                        ui_text_size: 50)),
              ),
              UiWidgets.uiVerticalSpace(280),
              InkWell(
                onTap: () {
                  Get.to(() => HomePage());
                },
                child: Container(
                  height: 100,
                  width: 200,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: obj1.themeColor.value
                              ? [Colors.black, Colors.black]
                              : [Colors.greenAccent, Colors.brown.shade400])),
                  child: Center(
                    child: Image.asset(
                      "assets/power.png",
                      scale: 7,
                      color:
                          obj1.themeColor.value ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ),
              UiWidgets.uiVerticalSpace(10),
              UiWidgets.uitext(
                  text: "S  t  a  r  t",
                  ui_text_size: 30,
                  ui_text_color:
                      obj1.themeColor.value ? Colors.black : Colors.black),
            ],
          ),
          // ),
          // bottomNavigationBar: CurvedNavigationBar(
          //   height: 70,
          //   color: obj1.themeColor.value ? Colors.black : Colors.greenAccent,
          //   backgroundColor: Colors.white,
          //   items: <Widget>[
          //     IconButton(
          //       onPressed: () {
          //         Get.to(() => HomePage());
          //       },
          //       icon: Icon(
          //         Icons.home,
          //         color: obj1.themeColor.value ? Colors.white : Colors.black,
          //       ),
          //     ),
          //     IconButton(
          //       onPressed: () {
          //         Get.to(() => CounterPage());
          //       },
          //       icon: Icon(
          //         Icons.next_plan,
          //         color: obj1.themeColor.value ? Colors.white : Colors.black,
          //       ),
          //     ),
          //   ],
          //   onTap: (index) {
          //     //Handle button tap
          //   },
        ),
      );
    });
  }
}
