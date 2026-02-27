List<ModelForm> dataList = [];
class ModelForm {
  String name;
  String number;
  String street;
  String villageName;
  String pinCode;
  String district;
  String state;

  ModelForm({
    required this.name,
    required this.number,
    required this.street,
    required this.villageName,
    required this.pinCode,
    required this.district,
    required this.state,
  });
}
