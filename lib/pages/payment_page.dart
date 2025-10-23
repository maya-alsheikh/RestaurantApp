import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
      ),
      body: Column(children: [
        CreditCardWidget(
          cardNumber: cardNumber  ,
         expiryDate: expiryDate, 
        cardHolderName: cardHolderName, 
        cvvCode: cvvCode, 
        showBackView: isCvvFocused,
       onCreditCardWidgetChange: (p0) {},
        ) ,
        CreditCardForm(
        cardNumber: cardNumber, 
        expiryDate: expiryDate, 
        cardHolderName: cardHolderName, 
        cvvCode: cvvCode, 
        onCreditCardModelChange: (data) {
          setState(() {
            cardNumber = data.cardNumber;
            expiryDate = data.expiryDate;
            cardHolderName = data.cardHolderName;
            cvvCode = data.cvvCode;
            isCvvFocused = data.isCvvFocused;
          });
        }, 
        formKey: formKey)
      ],),
      
    );
  }
}