import 'package:flutter/material.dart';

class Spacing {
  static Widget vertical(double height) => SizedBox(
    height: height,
  );

  static Widget horizontal(double width) => SizedBox(
    width: width,
  );
}
