import 'dart:io' show Platform;

import 'package:permission_handler/permission_handler.dart';

enum PermissionResult {
  granted,
  denied,

  /// The user chose "don't ask again" / denied on iOS: only the Settings app can change it.
  permanentlyDenied,

  /// Blocked by parental controls or device management.
  restricted,
}

/// Requests runtime permissions only when a feature is first used.
abstract class PermissionService {
  Future<PermissionResult> requestCamera();
  Future<PermissionResult> requestMicrophone();
  Future<bool> openSettings();
}

class PlatformPermissionService implements PermissionService {
  const PlatformPermissionService();

  @override
  Future<PermissionResult> requestCamera() async => _map(await Permission.camera.request());

  @override
  Future<PermissionResult> requestMicrophone() async {
    final mic = _map(await Permission.microphone.request());
    // iOS also needs Speech Recognition permission to turn audio into text.
    if (mic != PermissionResult.granted || !Platform.isIOS) return mic;
    return _map(await Permission.speech.request());
  }

  @override
  Future<bool> openSettings() => openAppSettings();

  static PermissionResult _map(PermissionStatus s) => switch (s) {
    PermissionStatus.granted || PermissionStatus.limited || PermissionStatus.provisional => PermissionResult.granted,
    PermissionStatus.permanentlyDenied => PermissionResult.permanentlyDenied,
    PermissionStatus.restricted => PermissionResult.restricted,
    PermissionStatus.denied => PermissionResult.denied,
  };
}
