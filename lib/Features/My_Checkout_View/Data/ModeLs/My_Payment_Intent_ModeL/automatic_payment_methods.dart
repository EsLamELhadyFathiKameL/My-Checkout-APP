class MyAutomaticPaymentMethods {
  bool? enabled;

  MyAutomaticPaymentMethods({this.enabled});

  factory MyAutomaticPaymentMethods.fromJson(Map<String, dynamic> json) {
    return MyAutomaticPaymentMethods(enabled: json['enabled'] as bool?);
  }

  Map<String, dynamic> toJson() => {'enabled': enabled};
}
