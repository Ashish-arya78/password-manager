import 'package:cred_manager/Helper/icon_helper.dart';
import 'package:cred_manager/Models/account_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CustomTextEditWidget extends StatefulWidget {
  String fieldName;
  String fieldValue;
  bool isEditable;
  bool isSecure;
  bool isVisible = false;

  CustomTextEditWidget(
      this.fieldName, this.fieldValue, this.isEditable, this.isSecure,
      {Key? key})
      : super(key: key) {
    isVisible = isSecure;
  }

  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('Copied', '', snackPosition: SnackPosition.BOTTOM);
  }

  @override
  CustomEditTextState createState() => CustomEditTextState();
}

class CustomEditTextState extends State<CustomTextEditWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          headerRow(),
          const SizedBox(height: 5),
          editTextField(),
        ],
      ),
    );
  }

  Widget headerRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          widget.fieldName,
          maxLines: 1,
          softWrap: true,
          style: Get.theme.textTheme.subtitle2,
        ),
        InkWell(
          onTap: () => {},
          child: Icon(
            Icons.delete,
            color: Get.theme.errorColor,
            size: 15,
          ),
        )
      ],
    );
  }

  Widget editTextField() {
    return Container(
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Get.theme.canvasColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
              child: TextFormField(
            initialValue: widget.fieldValue,
            enabled: widget.isEditable,
            obscureText: widget.isVisible,
            autofocus: true,
            enableSuggestions: false,
            autocorrect: false,
            decoration: const InputDecoration.collapsed(
              hintText: 'Value',
            ),
            validator: (val) {
              if (val != null) return null;
              return 'Please enter value';
            },
            onChanged: (val) {
              widget.fieldValue = val;
            },
            onFieldSubmitted: (_) => FocusScope.of(Get.context!).nextFocus(),
            textInputAction: TextInputAction.next,
          )),
          const SizedBox(width: 5),
          InkWell(
              onTap: () => {copyText(widget.fieldValue)},
              child: Container(
                decoration: BoxDecoration(
                  color: Get.theme.canvasColor,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(8.0),
                child: const Icon(Icons.copy),
              )),
          const SizedBox(width: 5),
          widget.isSecure
              ? InkWell(
                  onTap: () => {
                        setState(() {
                          widget.isVisible = !widget.isVisible;
                        })
                      },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Get.theme.canvasColor,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8.0),
                    child: const Icon(
                      Icons.password,
                      size: 20,
                    ),
                  ))
              : Container(),
        ],
      ),
    );
  }

  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    Get.snackbar('Copied', '', snackPosition: SnackPosition.BOTTOM);
  }
}
