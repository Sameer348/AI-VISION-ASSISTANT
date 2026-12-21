import 'package:flutter/material.dart';

import '../../features/camera/live_camera_screen.dart';
import '../../features/detection/detection_results_screen.dart';
import '../../features/help/help_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/voice_assistant/voice_assistant_screen.dart';

abstract final class Routes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const settings = '/settings';
  static const help = '/help';
  static const camera = '/camera';
  static const results = '/results';
  static const assistant = '/assistant';

  static final Map<String, WidgetBuilder> table = {
    splash: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    home: (_) => const HomeScreen(),
    settings: (_) => const SettingsScreen(),
    help: (_) => const HelpScreen(),
    camera: (_) => const LiveCameraScreen(),
    results: (_) => const DetectionResultsScreen(),
    // `arguments: true` starts listening immediately (from the camera's Ask button).
    assistant: (c) => VoiceAssistantScreen(listenOnOpen: ModalRoute.of(c)?.settings.arguments == true),
  };
}
