import 'package:flutter/widgets.dart';
import 'model.dart';

class EditDetailsProvider extends ChangeNotifier {
  final globalKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController villageNameController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController districtController = TextEditingController();
  TextEditingController stateController = TextEditingController();

  updateData(int id) {
    dataList[id] = ModelForm(
      name: nameController.text,
      number: numberController.text,
      street: streetController.text,
      villageName: villageNameController.text,
      pinCode: pinCodeController.text,
      district: districtController.text,
      state: stateController.text,
    );
  }

}