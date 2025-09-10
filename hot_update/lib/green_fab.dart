import 'package:eval_annotation/eval_annotation.dart';
import 'package:flutter/material.dart';

@RuntimeOverride('#myapp_fab_icon')
Widget fabIconUpdate() {
  return const Icon(
    Icons.eco,
    color: Colors.lightGreen,
  );
}


