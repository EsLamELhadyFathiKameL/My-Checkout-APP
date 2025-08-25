import 'details.dart';

class MyAmountModeL {
  final String? total;
  final String? currency;
  final MyDetaiLs? details;

  MyAmountModeL({
    required this.total,
    required this.currency,
    required this.details,
  });

  factory MyAmountModeL.fromJson(Map<String, dynamic> json) => MyAmountModeL(
    total: json['total'] as String?,
    currency: json['currency'] as String?,
    details:
        json['details'] == null
            ? null
            : MyDetaiLs.fromJson(json['details'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'total': total,
    'currency': currency,
    'details': details?.toJson(),
  };
}
