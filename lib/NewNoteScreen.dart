import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_1/model.dart';
import 'package:intl/intl.dart'; // <- مهم جدا للـ DateFormat

class Newnotescreen extends StatefulWidget {
  final Notemodel? noteToEdit;
  final int? index;

  const Newnotescreen({super.key, this.noteToEdit, this.index});

  @override
  State<Newnotescreen> createState() => _NewnotescreenState();
}

class _NewnotescreenState extends State<Newnotescreen> {
  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();
  final _key = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    controller1.text = widget.noteToEdit?.title ?? '';
    controller2.text = widget.noteToEdit?.typesomething ?? '';
  }

  // إصلاح مشكلة DateFormat
  String getCurrentDate() {
    return DateFormat('yyyy-MM-dd – kk:mm').format(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Back",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: Color(0xff04332D),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: Color(0xff04332D),
                borderRadius: BorderRadius.circular(15),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
                icon: Icon(
                  Icons.check_circle_outline,
                  color: Colors.white,
                ),
                onPressed: () async {
                  if (!_key.currentState!.validate()) return;

                  Notemodel model = Notemodel(
                    title: controller1.text,
                    typesomething: controller2.text,
                    date: getCurrentDate(),
                  );

                  final pref = await SharedPreferences.getInstance();
                  final notgeson = pref.getString("note");
                  List<dynamic> listnote = [];

                  if (notgeson != null) {
                    listnote = jsonDecode(notgeson);
                  }

                  if (widget.noteToEdit != null && widget.index != null) {
                    listnote[widget.index!] = model.toMap();
                  } else {
                    listnote.add(model.toMap());
                  }

                  await pref.setString("note", jsonEncode(listnote));
                  Navigator.of(context).pop(true);
                },
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Form(
            key: _key,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TextFormField(
                    controller: controller1,
                    maxLines: 2,
                    decoration: InputDecoration(
                      hintText: "Title",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                    validator: (value) {
                      if (value?.trim().isEmpty ?? true) {
                        return "Please enter title";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 25),
                  TextFormField(
                    controller: controller2,
                    maxLines: 6,
                    decoration: InputDecoration(
                      hintText: "Type something...",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                    validator: (value) {
                      if (value?.trim().isEmpty ?? true) {
                        return "Please enter Type something";
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
