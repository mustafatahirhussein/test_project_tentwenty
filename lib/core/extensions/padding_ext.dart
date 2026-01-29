import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

extension PaddingExt on Widget {
  Widget applyPadding({double? h, double? v}) => Padding(
    padding: .symmetric(horizontal: h ?? 3.sw, vertical: v ?? 4.sh),
    child: this,
  );
}
