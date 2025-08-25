import 'card.dart';
import 'link.dart';

class MyPaymentMethodOptions {
  MyCard? card;
  MyLink? link;

  MyPaymentMethodOptions({this.card, this.link});

  factory MyPaymentMethodOptions.fromJson(Map<String, dynamic> json) {
    return MyPaymentMethodOptions(
      card:
          json['card'] == null
              ? null
              : MyCard.fromJson(json['card'] as Map<String, dynamic>),
      link:
          json['link'] == null
              ? null
              : MyLink.fromJson(json['link'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
    'card': card?.toJson(),
    'link': link?.toJson(),
  };
}
