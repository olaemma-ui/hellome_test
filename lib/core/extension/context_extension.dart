import 'package:flutter/material.dart';

import '../utils/screen_utils.dart';

extension ContextExtension on BuildContext {
  bool get isMobile => ScreenUtils.isMobile(this);
  bool get isTablet => ScreenUtils.isTablet(this);
  bool get isDesktop => ScreenUtils.isDesktop(this);
}
