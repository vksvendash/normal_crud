import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'add_new_detail.dart';
import 'edit_details.dart';
import 'model.dart';

class AllAddress extends StatefulWidget {
  const AllAddress({super.key});

  @override
  State<AllAddress> createState() => _AllAddressState();
}

class _AllAddressState extends State<AllAddress> {
  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    double heightScreen = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text("All Address"),
        centerTitle: true,
        backgroundColor: Colors.orange,
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(value: "Logout", child: TextButton(onPressed: () {
                Fluttertoast.showToast(msg: "you are logout");
              }, child: Text("Logout"))),
              PopupMenuItem(value: "AddNow", child: TextButton(onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => AddNewDetail(),));
                setState(() {

                });
              }, child: Text("AddNow"))),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Divider(),
          Expanded(
            child: ListView.separated(
              itemCount: dataList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Container(
                      width: widthScreen,
                      decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.orange
                    ),
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                        vertical: 25,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(dataList[index].name),
                          Wrap(
                            children: [
                              Text("${dataList[index].street} ,"),
                              Text(" ${dataList[index].villageName} ,"),
                              Text(" ${dataList[index].pinCode} ,"),
                              Text(" ${dataList[index].district} ,"),
                              Text(" ${dataList[index].state}"),
                            ],
                          ),

                          Text("Phone number: ${dataList[index].number}"),
                          Center(
                            child: Padding(
                                padding: const EdgeInsets.only(top: 25.0),
                                child: SizedBox(
                                width: 200,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      side: BorderSide(width: 1),
                                    ),
                                  ),
                                  onPressed: () async{
                                    final result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => EditDetails(
                                          index: index,
                                          name: dataList[index].name,
                                          number: dataList[index].number,
                                          street: dataList[index].street,
                                          villageName:
                                          dataList[index].villageName,
                                          pinCode: dataList[index].pinCode,
                                          district:
                                          dataList[index].district,
                                          state: dataList[index].state,
                                        ),
                                      ),
                                    );

                                    if (result == true) {
                                      setState(() {}); // update UI after edit
                                    }
                                  },
                                  child: Text("Edit address"),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              separatorBuilder: (BuildContext context, int index) {
                return Divider();
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: SizedBox(
              width: 250,
              height: 60,
              child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(width: 1),),),
                onPressed: () async{
                var result=await Navigator.push(context, MaterialPageRoute(builder: (context) => AddNewDetail()),);
                  if (result == true) {
                    setState(() {});
                  }
                },
                child: Text("Add Now"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}