import 'package:material_ui/material_ui.dart';
import 'package:otpapp/controller/otp.dart';
import 'package:otpapp/model/otp_key.dart';
import 'package:otpapp/util/color.dart';
import 'package:otpapp/util/message.dart';
import 'package:otpapp/util/util.dart';

import '../util/media.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    // 한번 반응형에 맞춰 바뀌고 그 이후로 쭉 고정
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      displayTextSize = (deviceWidth(context) * 0.0889).clamp(30, 34);
      titleSize = (deviceWidth(context) * 0.0778).clamp(26, 30);
      sectionSize = (deviceWidth(context) * 0.0667).clamp(22, 26);
      subTitleSize = (deviceWidth(context) * 0.0556).clamp(18, 22);
      bodyLargeSize = (deviceWidth(context) * 0.05).clamp(16, 20);
      bodySize = (deviceWidth(context) * 0.0417).clamp(13, 17);
      captionSize = (deviceWidth(context) * 0.0333).clamp(10, 14);
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      backgroundColor: background,
      body: content(),
    );
  }

  Widget content() => ValueListenableBuilder(
    valueListenable: OtpController.otps,
    builder: (context, List<OtpKeyModel> otps, child) => otps.isNotEmpty
        ? SingleChildScrollView(
            padding: scrollPadding(),
            child: Column(children: []),
          )
        : nothingOtpValues(),
  );

  Widget nothingOtpValues() => Center(
    child: Column(
      mainAxisAlignment: .center,
      children: [
        Icon(
          Icons.add_box_outlined,
          color: primary,
          size: deviceWidth(context) * 0.2,
        ),
        Text(
          nothingOtpMessage,
          style: TextStyle(
            color: primary,
            fontSize: bodyLargeSize,
            fontWeight: .bold,
          ),
        ),
        Text(
          guideInsertOtpMessage,
          style: TextStyle(color: primary, fontSize: bodySize),
        ),
      ],
    ),
  );

  AppBar appBar() => AppBar(
    backgroundColor: Colors.transparent,
    title: ConstrainedBox(
      constraints: BoxConstraints(minWidth: 30, maxWidth: 42),
      child: Image.asset(
        'assets/logo_icon.png',
        width: deviceWidth(context) * 0.1,
      ),
    ),
    actionsPadding: .only(right: 10),
    actions: [
      dropMenu()
    ],
  );

  Widget dropMenu() {
    double iconSize = deviceWidth(context) * 0.05;

    return PopupMenuButton(
      color: actionBackground,
      iconColor: primary,
      itemBuilder: (context) => <PopupMenuItem>[
        PopupMenuItem(
          onTap: () {},
          child: Row(
            spacing: 10,
            children: [
              Icon(Icons.qr_code, size: iconSize, color: secondary),
              Text(
                'QR 코드 스캔',
                style: TextStyle(color: secondary, fontSize: captionSize),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          onTap: () {},
          child: Row(
            spacing: 10,
            children: [
              Icon(Icons.keyboard, size: iconSize, color: secondary),
              Text(
                '설정키 입력',
                style: TextStyle(color: secondary, fontSize: captionSize),
              ),
            ],
          ),
        )
      ],
    );
  }
}
