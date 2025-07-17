import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class OneToOneVideoCall extends StatelessWidget {
  final String callID;
  final String userName;

  const OneToOneVideoCall({
    super.key,
    required this.callID,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    String userId = DateTime
        .now()
        .microsecondsSinceEpoch
        .toString();

    return ZegoUIKitPrebuiltCall(
      appID: 763624557,
      appSign:
      '10e7e5efbc2818734aa216275edeada433158f3519edbec59dbefd66f8fd1180',
      userID: userId,
      userName: userName + userId,
      callID: callID,
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
    );
  }
}
