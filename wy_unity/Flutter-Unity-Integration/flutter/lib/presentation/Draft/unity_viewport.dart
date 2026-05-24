import 'package:flutter/material.dart';
import 'package:flutter_unity_widget/flutter_unity_widget.dart';

class UnityViewport extends StatefulWidget {
  const UnityViewport({super.key});
  @override
  State<UnityViewport> createState() => _UnityViewportState();
}

class _UnityViewportState extends State<UnityViewport> {
  UnityWidgetController? _unityWidgetController;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTapDown: (details) => setCubePosition,
        ),
        UnityWidget(onUnityCreated: onUnityCreated),
      ],
    );
  }

  void setCubePosition(TapDownDetails details) {
    _unityWidgetController?.postJsonMessage("Cube", "SetCubePosition",
        {"x": details.localPosition.dx, "y": details.localPosition.dy});
  }

  void onUnityCreated(dynamic message) {
    print('Received message from unity: ${message.toString()}');
  }
}
