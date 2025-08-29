import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tasbeeh_app/constant/counter_controler.dart';

class UiWidgets {
  CounterControler obj1 = Get.put(CounterControler());
  static Widget uitext(
      {required String text,
      required double ui_text_size,
      required Color ui_text_color}) {
    return Text(
      text,
      style: TextStyle(
          fontSize: ui_text_size,
          color: ui_text_color,
          fontWeight: FontWeight.bold),
    );
  }

  static uiHorizontalSpace(double size) {
    return SizedBox(
      width: size,
    );
  }

  static Container uiContainer(
      {required double cHeight,
      required double cTextsize,
      required double cRadius,
      required Color cColor,
      required double cWidth,
      required String cText,
      required List<Color> cColors}) {
    return Container(
      padding: EdgeInsets.all(10),
      height: cHeight,
      width: cWidth,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(cRadius),
          gradient: LinearGradient(colors: cColors)),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            cText,
            style: TextStyle(
              color: cColor,
              fontSize: cTextsize,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  static Widget uiVerticalSpace(double size) {
    return SizedBox(
      height: size,
    );
  }
}
