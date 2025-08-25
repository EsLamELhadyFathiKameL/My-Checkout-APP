part of 'my_custom_stripe_payment_cubit.dart';

sealed class MyCustomStripePaymentStates extends Equatable {
  const MyCustomStripePaymentStates();

  @override
  List<Object> get props => [];
}

final class MyCustomStripePaymentInitiaLState
    extends MyCustomStripePaymentStates {}

final class MyCustomStripePaymentLoadingState
    extends MyCustomStripePaymentStates {}

final class MyCustomStripePaymentSuccessState
    extends MyCustomStripePaymentStates {}

final class MyCustomStripePaymentFaiLureState
    extends MyCustomStripePaymentStates {
  final String errorMessage;
  const MyCustomStripePaymentFaiLureState({required this.errorMessage});
}
