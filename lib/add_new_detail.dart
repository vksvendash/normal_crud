import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'all_address.dart';
import 'model.dart';

class AddNewDetail extends StatefulWidget {
  const AddNewDetail({super.key});
  @override
  State<AddNewDetail> createState() => _AddNewDetailState();
}

class _AddNewDetailState extends State<AddNewDetail> {
  var name=TextEditingController();
  var phone=TextEditingController();
  var street=TextEditingController();
  var village=TextEditingController();
  var pincode=TextEditingController();
  var district=TextEditingController();
  var state=TextEditingController();
  var formkey=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add new details",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
         Form(
           key: formkey,
             child: Column(
               children: [
                 Padding(
                   padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                   child: TextFormField(controller: name,decoration: InputDecoration(hintText: "Enter name",border: OutlineInputBorder()),
                     validator: (value) {
                       if(value==null || value.isEmpty){
                         return "Enter name";
                       }
                       return null;
                     },),
                 ),
                 Padding(
                   padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                   child: TextFormField( maxLength: 10, controller: phone,keyboardType: TextInputType.number,decoration: InputDecoration(hintText: "Enter phone",border: OutlineInputBorder()), validator: (value) {
                       return validateMobile(value ?? "");
                     },

                     ),
                 ),
                 Padding(
                   padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                   child: TextFormField(controller: street,decoration: InputDecoration(hintText: "Enter street",border: OutlineInputBorder()),
                     validator: (value) {
                       if(value==null || value.isEmpty){
                         return "Enter street";
                       }
                       return null;
                     },),
                 ),
                 Padding(
                   padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                   child: TextFormField(controller: village,decoration: InputDecoration(hintText: "Enter village name",border: OutlineInputBorder()),
                     validator: (value) {
                       if(value==null || value.isEmpty){
                         return "Enter village name";
                       }
                       return null;
                     },),
                 ),
                 Padding(
                   padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                   child: TextFormField(controller: pincode,decoration: InputDecoration(hintText: "Enter pin code",border: OutlineInputBorder()),
                     validator: (value) {
                       if(value==null || value.isEmpty){
                         return "Enter pin code";
                       }
                       return null;
                     },),
                 ),
                 Padding(
                   padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                   child: TextFormField(controller: district,decoration: InputDecoration(hintText: "Enter district",border: OutlineInputBorder()),
                     validator: (value) {
                       if(value==null || value.isEmpty){
                         return "Enter district";
                       }
                       return null;
                     },),
                 ),
                 Padding(
                   padding: const EdgeInsets.only(left: 20,right: 20,top: 20),
                   child: TextFormField(controller: state,decoration: InputDecoration(hintText: "Enter state",border: OutlineInputBorder()),
                     validator: (value) {
                       if(value==null || value.isEmpty){
                         return "Enter state";
                       }
                       return null;
                     },),
                 ),
                 SizedBox(
                   height: 20,
                 ),
                 ElevatedButton(onPressed: () {
                   if(formkey.currentState!.validate()){
                      ModelForm FindDataFromModel=ModelForm(name: name.text, number: phone.text, street: street.text, villageName: village.text, pinCode: pincode.text, district: district.text, state: state.text);
                      dataList.add(FindDataFromModel);
                     Navigator.pop(context,true);
                   }
                 }, child: Text("Add Now",style: TextStyle(color: Colors.white),), style: ElevatedButton.styleFrom(backgroundColor: Colors.orange,shape: RoundedRectangleBorder()),)
               ],
             )
         )
        ],
      ),
    );
  }

  String? validateMobile(String value) {
    String pattern = r'^[0-9]{1,10}$'; // Allows up to 10 digits
    RegExp regExp = RegExp(pattern);
    if (value.isEmpty) {
      return "Please enter mobile number";
    } else if (!regExp.hasMatch(value)) {
      return "Please enter a valid mobile number (max 10 digits)";
    } else if (value.length < 10) {
      return "Mobile number should be 10 digits";
    }

    return null; // valid case
  }
}
