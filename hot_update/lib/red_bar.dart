import 'package:eval_annotation/eval_annotation.dart';
import 'package:flutter/material.dart';



@RuntimeOverride('#myapp_main_scaffold_2')
Widget scaffoldUpdate2(
    BuildContext context, int counter, void Function() incrementCounter) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("Time counter"),
      backgroundColor: Colors.red,
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text(
            'You have added this many seconds2:',
          ),
          Text(
            '$counter',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: incrementCounter,
      tooltip: 'Increment',
      child: Icon(Icons.mobile_friendly),
    ),
  );
}