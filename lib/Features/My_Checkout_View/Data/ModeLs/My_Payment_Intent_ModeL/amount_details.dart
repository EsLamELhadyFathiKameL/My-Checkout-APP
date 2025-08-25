import 'tip.dart';

class MyAmountDetaiLs {
  MyTip? tip;

  MyAmountDetaiLs({this.tip});

  factory MyAmountDetaiLs.fromJson(Map<String, dynamic> json) =>
      MyAmountDetaiLs(
        tip:
            json['tip'] == null
                ? null
                : MyTip.fromJson(json['tip'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {'tip': tip?.toJson()};
}
