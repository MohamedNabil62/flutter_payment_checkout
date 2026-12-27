import 'package:checkout_payment_ui/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

/// App bar shared by the checkout screens.
///
/// The back arrow is a button: the plain image it used to be could not be
/// tapped, so the only way back was the system gesture.
AppBar buildAppBar({String? title}) {
  return AppBar(
    leading: Builder(
      builder: (context) => IconButton(
        onPressed: () => Navigator.of(context).maybePop(),
        icon: SvgPicture.asset('assets/images/arrow.svg'),
      ),
    ),
    elevation: 0,
    backgroundColor: Colors.transparent,
    centerTitle: true,
    title: Text(
      title ?? '',
      textAlign: TextAlign.center,
      style: Styles.style25,
    ),
  );
}
