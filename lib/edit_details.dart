import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'edit_provider.dart';

class EditDetails extends StatefulWidget {
  final int index;
  String name;
  String number;
  String street;
  String villageName;
  String pinCode;
  String district;
  String state;

  EditDetails({
    super.key,
    required this.index,
    required this.name,
    required this.number,
    required this.street,
    required this.villageName,
    required this.pinCode,
    required this.district,
    required this.state,
  });

  @override
  State<EditDetails> createState() => _EditDetailsState();
}

class _EditDetailsState extends State<EditDetails> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<EditDetailsProvider>(context,listen: false);
    provider.nameController.text = widget.name;
    provider.numberController.text = widget.number;
    provider.streetController.text = widget.street;
    provider.villageNameController.text = widget.villageName;
    provider.pinCodeController.text = widget.pinCode;
    provider.districtController.text = widget.district;
    provider.stateController.text = widget.state;
    return Scaffold(
      appBar: AppBar(
          title: Text("Edit Details"),
          centerTitle: true,
          backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Form(
          key: provider.globalKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: Column(
              children: [
                SizedBox(height: 20),
                TextFormField(controller: provider.nameController, decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),), hintText: "Enter name.",),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "name is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(controller: provider.numberController, maxLength: 10,keyboardType: TextInputType.number, decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),), hintText: "Enter phone.",),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "street is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(controller: provider.streetController, decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),), hintText: "Enter street.",),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "street is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(controller: provider.villageNameController,decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),), hintText: "Enter village name.",),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "village name is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(controller: provider.pinCodeController, keyboardType: TextInputType.number, decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),), hintText: "Enter pin code.",),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "pin code is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(controller: provider.districtController, decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),),hintText: "Enter district.",),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "district is required";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(controller: provider.stateController, decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),), hintText: "Enter state.",),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return " state is required";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(width: 1),
                      ),
                    ),
                    onPressed: () {
                      if (provider.globalKey.currentState!.validate()) {
                        provider.updateData(widget.index);
                        Navigator.pop(context, true);
                      }
                    },
                    child: Text("Save Now"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
