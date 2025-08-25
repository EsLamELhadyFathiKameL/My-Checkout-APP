import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_checkout_app/Core/UtiLs/my_custom_styles.dart';

AppBar myCustomAPPBarWidget({final String? titLe, final VoidCallback? onTap}) {
  return AppBar(
    leading: Center(
      child: GestureDetector(
        onTap: onTap,
        child: SvgPicture.asset(
          "Images/Arrow.svg",
          colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcOut),
        ),
      ),
    ),
    elevation: 0,
    backgroundColor: Colors.transparent,
    centerTitle: true,
    title: Text(
      titLe ?? "",
      textAlign: TextAlign.center,
      style: MyCustomStyLes.myStyLe25,
    ),
  );
}
