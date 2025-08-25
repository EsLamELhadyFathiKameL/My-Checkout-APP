class MyPaymentIntentInputModeL {
  final int amount;
  final String currency;
  final String customerID;

  MyPaymentIntentInputModeL({
    required this.amount,
    required this.currency,
    required this.customerID,
  });
  toJson() {
    return {
      'amount': "${amount}00",
      'currency': currency,
      'customer': customerID,
    };
  }
}
