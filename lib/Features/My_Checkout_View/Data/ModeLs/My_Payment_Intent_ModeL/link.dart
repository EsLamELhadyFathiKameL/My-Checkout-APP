class MyLink {
  dynamic persistentToken;

  MyLink({this.persistentToken});

  factory MyLink.fromJson(Map<String, dynamic> json) =>
      MyLink(persistentToken: json['persistent_token'] as dynamic);

  Map<String, dynamic> toJson() => {'persistent_token': persistentToken};
}
