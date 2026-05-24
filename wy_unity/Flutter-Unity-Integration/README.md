# Flutter 与 Unity 集成开发说明
## 1. 环境配置
- **Flutter**: >=3.0.0
- **Dart**: >=2.17.0
- **Unity**: 2021.3.45f1c1
- **Gradle**: 7.2
- **AndroidSDK**: 34
- **OpenJDK**: 11
- **Kotlin**: 1.8.22
- **flutter-unity-view-widget**: 3.24
- **fuw**: -2022.1.1-v2

## 2.快速开始
1.用unity editor编辑unity文件夹中的项目

2.在菜单栏-file-build settings中选择add open scenes添加当前场景导出

3.在菜单栏中选择flutter，在弹出下拉栏中选择对应平台，完成后flutter文件夹中对应平台文件夹中会多出一个unityLibrary文件夹

4.在flutter中运行build或者run
>注意本项目将flutter和unity部分分开实现，而不是该库示例中将unity工程包含在flutter文件夹中。如果重新导入fuw包需要手动修改build.cs中的文件路径。

## 3. 双向通信示例
#### Flutter → Unity
```dart
void setCubePosition(TapDownDetails details) {
	_unityWidgetController?.postJsonMessage("Cube", "SetCubePosition",{"x": details.localPosition.dx, "y": details.localPosition.dy});
}

void onUnityCreated(dynamic message) {
	print('Received message from unity: ${message.toString()}');
}
```

#### Unity → Flutter
```csharp
void SetCubePosition(Dictionary<string,dynamic> ScreenPos){
  Ray ray = Camera.main.ScreenPointToRay(newVector2(ScreenPos["x"],ScreenPos["y"]));
  RaycastHit hit;
  if (Physics.Raycast(ray, out hit)){
  transform.position = hit.point;
  }
}
```
>注意在unity接收json消息时参数类型是Dictionary<string,dynamic>
---

- [flutter_unity_view_widget GitHub](https://github.com/juicycleff/flutter-unity-view-widget)
- [Unity-Flutter 混合开发最佳实践](https://medium.com/flutter-community/unity-flutter-hybrid-development)

---
