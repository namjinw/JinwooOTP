import 'package:material_ui/material_ui.dart';

// 반응형은 너비 360px, 높이 800px을 기준으로 반응형을 잡음
deviceWidth(context) => MediaQuery.sizeOf(context).width;
deviceheight(context) => MediaQuery.sizeOf(context).height;

scrollPadding() => EdgeInsets.symmetric(horizontal: 15, vertical: 20);