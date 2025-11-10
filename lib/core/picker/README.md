# select_picker

相册选择照片或者拍照

## Flutter

image_picker: ^1.1.2

wechat_assets_picker: ^9.4.2

image_cropper: ^9.0.0

## 权限申请

### Android

```xml

<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:tools="http://schemas.android.com/tools" package="com.your.app">
    <!--请求图片和相机权限-->
    <uses-permission android:name="android.permission.CAMERA" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
    <uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />

    <!--裁剪图片需要的Activity-->
    <activity android:name="com.yalantis.ucrop.UCropActivity" android:screenOrientation="portrait"
        android:theme="@style/Theme.AppCompat.Light.NoActionBar" />
</manifest>
```

### iOS

1. 在 `ios/Podfile` 中指定最低构建版本至 **11.0**。
   ```ruby
   platform :ios, '11.0'
   ```
   如果该行以 `#` (注释) 开头，请把 `#` 删除。
2. 将以下内容添加至 `Info.plist`。

```
<key>NSPhotoLibraryUsageDescription</key>
<string>你的相册权限描述</string>
<key>NSCameraUsageDescription</key>
<string>你的摄像头权限描述</string>
```

## 示例代码

```dart
/// 选择照片
PickerPhotoUtils.pickerPhoto
```

```dart
/// 拍照
PickerPhotoUtils.pickerCamera
```

```dart
/// 裁剪照片
PickerPhotoUtils.cropImage
```

