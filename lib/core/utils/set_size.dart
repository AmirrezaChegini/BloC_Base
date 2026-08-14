import 'package:bloc_base/core/utils/my_device.dart';
import 'package:flutter/cupertino.dart';

dynamic setSize({
  required BuildContext context,
  dynamic mobile,
  dynamic tablet,
  dynamic desktop,
}) {
  if (MyDevice.isMobile(context)) {
    return mobile;
  } else if (MyDevice.isTablet(context)) {
    return tablet;
  } else if (MyDevice.isDesktop(context)) {
    return desktop;
  }
}
