import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

class CustomButtonWidget extends StatelessWidget {
  final String title;
  final Function onClicked;

  const CustomButtonWidget(
    this.title, {
    Key? key,
    required this.onClicked,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: ElevatedButton(
        onPressed: () {
          onClicked();
        },
        child: Text(
          title,
        ),
      ),
    );
  }
}
