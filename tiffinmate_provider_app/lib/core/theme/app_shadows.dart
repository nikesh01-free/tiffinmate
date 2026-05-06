import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  static const BoxShadow shadow1 = BoxShadow(
    color: Color.fromRGBO(0, 0, 0, 0.05),
    offset: Offset(0, 1),
    blurRadius: 2,
    spreadRadius: 0,
  );

  static const BoxShadow shadow2 = BoxShadow(
    color: Color.fromRGBO(0, 0, 0, 0.07),
    offset: Offset(0, 2),
    blurRadius: 4,
    spreadRadius: -1,
  );

  static const BoxShadow shadow3 = BoxShadow(
    color: Color.fromRGBO(0, 0, 0, 0.1),
    offset: Offset(0, 4),
    blurRadius: 6,
    spreadRadius: -1,
  );

  static const BoxShadow shadow4 = BoxShadow(
    color: Color.fromRGBO(0, 0, 0, 0.1),
    offset: Offset(0, 10),
    blurRadius: 15,
    spreadRadius: -3,
  );

  static const BoxShadow shadow5 = BoxShadow(
    color: Color.fromRGBO(0, 0, 0, 0.25),
    offset: Offset(0, 20),
    blurRadius: 25,
    spreadRadius: -5,
  );
}
