class MyItem {
  String? name;
  int? quantity;
  String? price;
  String? currency;

  MyItem({this.name, this.quantity, this.price, this.currency});

  factory MyItem.fromJson(Map<String, dynamic> json) => MyItem(
    name: json['name'] as String?,
    quantity: json['quantity'] as int?,
    price: json['price'] as String?,
    currency: json['currency'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'quantity': quantity,
    'price': price,
    'currency': currency,
  };
}
