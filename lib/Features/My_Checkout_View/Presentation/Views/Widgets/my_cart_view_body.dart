import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_api_service.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_stripe_service.dart';
import 'package:my_checkout_app/Core/Widgets/my_custom_button_widget.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Data/Repos/my_checkout_repo_impl.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Manager/My_Custom_Stripe_Payment_Cubit/my_custom_stripe_payment_cubit.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_order_info_item.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_payment_methods_bottom_sheet.dart';
import 'package:my_checkout_app/Features/My_Checkout_View/Presentation/Views/Widgets/my_total_price.dart';

class MyCustomCartViewBody extends StatelessWidget {
  const MyCustomCartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 18),
          Expanded(child: Image.asset("Images/basket_image.png")),
          const SizedBox(height: 25),
          const MyCustomOrderInfoItem(
            titLe: "Order SubtotaL",
            vaLue: r"$42.97",
          ),
          const SizedBox(height: 3),
          const MyCustomOrderInfoItem(titLe: "Discount", vaLue: r"$0"),
          const SizedBox(height: 3),
          const MyCustomOrderInfoItem(titLe: "Shipping", vaLue: r"$8"),
          const Divider(thickness: 3, height: 34, color: Color(0xffC7C7C7)),
          const MyCustomTotaLPrice(titLe: "TotaL", vaLue: r"$50.97"),
          const SizedBox(height: 16),
          MyCustomButtonWidget(
            text: "CompLete Payment",
            onTap: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) {
              //       return const MyPaymentDetaiLsView();
              //     },
              //   ),
              // );
              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                builder: (context) {
                  return BlocProvider(
                    create:
                        (context) => MyCustomStripePaymentCubit(
                          myCustomCheckoutRepo:
                              MyCustomCheckoutRepoImpLementation(
                                myCustomStripeService: MyCustomStripeService(
                                  myCustomAPIService: MyCustomAPIService(),
                                ),
                              ),
                        ),
                    child: const MyCustomPaymentMethodsBottomSheet(),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
