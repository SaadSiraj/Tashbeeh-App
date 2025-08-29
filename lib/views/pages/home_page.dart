import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:tasbeeh_app/UiHelper/ui_widgets.dart';
import 'package:get/get.dart';
import 'package:tasbeeh_app/constant/app_text.dart';
import 'package:tasbeeh_app/constant/counter_controler.dart';
import 'package:tasbeeh_app/views/pages/counter_page.dart';
import 'package:tasbeeh_app/views/pages/start_screen.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  CounterControler obj1 = Get.put(CounterControler());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          // decoration: BoxDecoration(
          //   image: DecorationImage(
          //       image: AssetImage(Images.backgroundImage2), fit: BoxFit.cover),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: obj1.themeColor.value
                  ? [Colors.black, Colors.white]
                  : [
                      const Color.fromARGB(255, 136, 49, 18),
                      Colors.greenAccent
                    ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                UiWidgets.uiVerticalSpace(50),
                UiWidgets.uitext(
                    text: Apptext.bismillah,
                    ui_text_color:
                        obj1.themeColor.value ? Colors.white : Colors.black,
                    ui_text_size: 33),
                UiWidgets.uiVerticalSpace(30),
                Container(
                  height: 70,
                  width: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    gradient: LinearGradient(
                        colors: obj1.themeColor.value
                            ? [Colors.black, Colors.white]
                            : [Colors.greenAccent, Colors.brown]),
                  ),
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          obj1.changeTheme();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            height: 60,
                            width: 280,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(35),
                              color: obj1.themeColor.value
                                  ? Colors.black
                                  : Colors.white,
                            ),
                            child: Center(
                              child: UiWidgets.uitext(
                                  text: "C H A H G E      T H E M E",
                                  ui_text_color: obj1.themeColor.value
                                      ? Colors.white
                                      : Colors.black,
                                  ui_text_size: 20),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                UiWidgets.uiVerticalSpace(30),
                UiWidgets.uitext(
                    text: Apptext.tasbihat,
                    ui_text_size: 40,
                    ui_text_color:
                        obj1.themeColor.value ? Colors.white : Colors.black),
                UiWidgets.uiVerticalSpace(30),
                Container(
                  child: InkWell(
                    onTap: () {
                      obj1.zero();
                      Get.to(() => CounterPage());
                    },
                    child: UiWidgets.uiContainer(
                        cTextsize: 60,
                        cHeight: 120,
                        cRadius: 30,
                        cWidth: 400,
                        cColor:
                            obj1.themeColor.value ? Colors.white : Colors.black,
                        cText: Apptext.alhamdulillah,
                        cColors: obj1.themeColor.value
                            ? [Colors.black, Colors.black]
                            : [Colors.greenAccent, Colors.brown]),
                  ),
                ),
                UiWidgets.uiVerticalSpace(30),
                InkWell(
                  onTap: () {
                    obj1.zero();
                    Get.to(() => CounterPage());
                  },
                  child: UiWidgets.uiContainer(
                      cColor:
                          obj1.themeColor.value ? Colors.white : Colors.black,
                      cTextsize: 60,
                      cHeight: 120,
                      cRadius: 30,
                      cWidth: 400,
                      cText: Apptext.allahhuAkbar,
                      cColors: obj1.themeColor.value
                          ? [Colors.black, Colors.black]
                          : [Colors.greenAccent, Colors.brown]),
                ),
                UiWidgets.uiVerticalSpace(30),
                InkWell(
                  onTap: () {
                    obj1.zero();
                    Get.to(() => CounterPage());
                  },
                  child: UiWidgets.uiContainer(
                      cColor:
                          obj1.themeColor.value ? Colors.white : Colors.black,
                      cTextsize: 60,
                      cHeight: 120,
                      cRadius: 30,
                      cWidth: 400,
                      cText: Apptext.subhanAllah,
                      cColors: obj1.themeColor.value
                          ? [Colors.black, Colors.black]
                          : [Colors.greenAccent, Colors.brown]),
                ),
                UiWidgets.uiVerticalSpace(40),
                UiWidgets.uitext(
                    text: "Select any to count",
                    ui_text_size: 25,
                    ui_text_color: Colors.black)
                // CurvedNavigationBar(
                //   color: Colors.black,
                //   backgroundColor: Colors.white,
                //   items: <Widget>[
                //     IconButton(
                //       onPressed: () {
                //         Get.to(() => StartScreen());
                //       },
                //       icon: Icon(
                //         Icons.arrow_back,
                //         color: Colors.white,
                //       ),
                //     ),
                //     IconButton(
                //       onPressed: () {},
                //       icon: Icon(
                //         Icons.next_plan,
                //         color: Colors.white,
                //       ),
                //     ),
                //   ],
                //   onTap: (index) {
                //     //Handle button tap
                //   },
                // ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
