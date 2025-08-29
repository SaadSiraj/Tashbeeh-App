import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tasbeeh_app/UiHelper/ui_widgets.dart';
import 'package:tasbeeh_app/constant/counter_controler.dart';

class CounterPage extends StatelessWidget {
  CounterPage({super.key});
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
                    : [
                        const Color.fromARGB(255, 136, 49, 18),
                        Colors.greenAccent
                      ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )),
              child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: 100),
                      height: 200,
                      width: 300,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: LinearGradient(
                              colors: obj1.themeColor.value
                                  ? [Colors.black, Colors.black]
                                  : [Colors.greenAccent, Colors.brown])),
                      child: Center(
                        child: UiWidgets.uitext(
                            text: obj1.counter.value.toString(),
                            ui_text_color: obj1.themeColor.value
                                ? Colors.white
                                : Colors.black,
                            ui_text_size: 100),
                      ),
                    ),
                    UiWidgets.uiVerticalSpace(200),
                    Container(
                      height: 100,
                      width: 250,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          gradient: LinearGradient(
                              colors: obj1.themeColor.value
                                  ? [Colors.black, Colors.black]
                                  : [Colors.greenAccent, Colors.brown])),
                      child: Center(
                        child: InkWell(
                          onTap: () {
                            obj1.increment();
                          },
                          onDoubleTap: () {
                            obj1.decrement();
                          },
                          onLongPress: () {
                            obj1.zero();
                          },
                          child: Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                gradient: LinearGradient(
                                    colors: obj1.themeColor.value
                                        ? [Colors.black, Colors.white]
                                        : [Colors.brown, Colors.greenAccent])),
                          ),
                        ),
                      ),
                    ),
                    UiWidgets.uiVerticalSpace(10),
                    UiWidgets.uitext(
                        text: "C O U N T",
                        ui_text_size: 30,
                        ui_text_color:
                            obj1.themeColor.value ? Colors.black : Colors.black)
                  ])));
    });
  }
}
