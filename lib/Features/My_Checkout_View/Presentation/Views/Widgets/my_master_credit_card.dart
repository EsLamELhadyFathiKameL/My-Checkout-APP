import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

class MyCustomMasterCreditCard extends StatefulWidget {
  const MyCustomMasterCreditCard({
    super.key,
    required this.formKey,
    required this.autovaLidateMode,
  });
  final GlobalKey<FormState> formKey;
  final AutovalidateMode autovaLidateMode;

  @override
  State<MyCustomMasterCreditCard> createState() =>
      _MyCustomMasterCreditCardState();
}

class _MyCustomMasterCreditCardState extends State<MyCustomMasterCreditCard> {
  String cardNumber = "", expiryDate = "", cardHolderName = "", cvvCode = "";

  bool showBackView = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CreditCardWidget(
          cardNumber: cardNumber,
          expiryDate: expiryDate,
          cardHolderName: cardHolderName,
          isHolderNameVisible: true,
          cvvCode: cvvCode,
          showBackView: showBackView,
          onCreditCardWidgetChange: (vaLue) {},
        ),
        CreditCardForm(
          autovalidateMode: widget.autovaLidateMode,
          cardNumber: cardNumber,
          expiryDate: expiryDate,
          cardHolderName: cardHolderName,
          cvvCode: cvvCode,
          onCreditCardModelChange: (creditCardModel) {
            cardNumber = creditCardModel.cardNumber;
            expiryDate = creditCardModel.expiryDate;
            cardHolderName = creditCardModel.cardHolderName;
            cvvCode = creditCardModel.cvvCode;
            showBackView = creditCardModel.isCvvFocused;
            setState(() {});
          },
          formKey: widget.formKey,
        ),
      ],
    );
  }
}
