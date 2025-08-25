class MyDetaiLs {
  String? subtotal;
  String? shipping;
  int? shippingDiscount;

  MyDetaiLs({this.subtotal, this.shipping, this.shippingDiscount});

  factory MyDetaiLs.fromJson(Map<String, dynamic> json) => MyDetaiLs(
    subtotal: json['subtotal'] as String?,
    shipping: json['shipping'] as String?,
    shippingDiscount: json['shipping_discount'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'subtotal': subtotal,
    'shipping': shipping,
    'shipping_discount': shippingDiscount,
  };
}
