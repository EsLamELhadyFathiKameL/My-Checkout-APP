import 'item.dart';

class MyItemListModeL {
  List<MyItem>? items;

  MyItemListModeL({this.items});

  factory MyItemListModeL.fromJson(Map<String, dynamic> json) {
    return MyItemListModeL(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => MyItem.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'items': items?.map((e) => e.toJson()).toList(),
  };
}
