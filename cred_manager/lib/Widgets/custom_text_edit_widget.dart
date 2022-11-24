import 'package:cred_manager/Helper/icon_helper.dart';
import 'package:cred_manager/Models/account_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CustomTextEditWidget extends StatefulWidget {
  Key fieldKey;
  String fieldName;
  String fieldValue;
  bool isEditable;
  bool isSecure;
  bool isVisible = false;
  bool hideDelete;
  ValueChanged<String> onChanged;

  CustomTextEditWidget(
      {required this.fieldName,
      required this.fieldValue,
      required this.isEditable,
      required this.hideDelete,
      required this.onChanged,
      required this.isSecure,
      required this.fieldKey,
      Key? key})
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
          style: Get.theme.textTheme.subtitle1,
        ),
        widget.hideDelete
            ? Container()
            : InkWell(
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
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.canvasColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
              child: TextFormField(
            key: ValueKey(widget.fieldName),
            initialValue: widget.fieldValue,
            enabled: widget.isEditable,
            obscureText: widget.isVisible,
            enableSuggestions: false,
            autocorrect: false,
            style: Get.theme.textTheme.subtitle1,
            decoration: const InputDecoration.collapsed(
              hintText: 'Value',
            ),
            validator: (val) {
              if (val != null) return null;
              return 'Please enter value';
            },
            onChanged: (val) {
              widget.onChanged(val);
            },
            onFieldSubmitted: (_) => FocusScope.of(Get.context!).nextFocus(),
            textInputAction: TextInputAction.next,
          )),
          const SizedBox(width: 5),
          InkWell(
            onTap: () => {copyText(widget.fieldValue)},
            child: const Icon(
              Icons.copy,
              size: 22,
            ),
          ),
          const SizedBox(width: 5),
          widget.isSecure
              ? InkWell(
                  onTap: () => {
                    setState(() {
                      widget.isVisible = !widget.isVisible;
                    })
                  },
                  child: const Icon(
                    Icons.password,
                    size: 17,
                  ),
                )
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
