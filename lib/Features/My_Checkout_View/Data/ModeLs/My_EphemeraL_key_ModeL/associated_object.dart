class MyAssociatedObject {
  String? id;
  String? type;

  MyAssociatedObject({this.id, this.type});

  factory MyAssociatedObject.fromJson(Map<String, dynamic> json) {
    return MyAssociatedObject(
      id: json['id'] as String?,
      type: json['type'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'type': type};
}
