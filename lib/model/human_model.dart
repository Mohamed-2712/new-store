class HumanModel {
  final String name;
  final String avatar;

  HumanModel({required this.name, required this.avatar});

  factory HumanModel.fromJson(Map<String,dynamic> json){
    return HumanModel(name: json["name"], avatar: json["avatar"]);
  }
}
