import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/accessible_button.dart';
import '../../camera/services/camera_service.dart';
import '../../camera/widgets/camera_preview_widget.dart';
import '../../voice_assistant/services/tts_service.dart';
import '../widgets/feature_card.dart';

/// Accessible home screen for VisionAssist with camera preview and core actions.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CameraService _cameraService = CameraService();
  final TtsService _ttsService = TtsService();

  String _statusMessage = 'Ready. Select an assistive mode below.';

  @override
  void initState() {
    super.initState();
    _initializeServices();
  }

  Future<void> _initializeServices() async {
    await _ttsService.initialize();
    await _cameraService.initialize();
  }

  @override
  void dispose() {
    _cameraService.dispose();
    _ttsService.dispose();
    super.dispose();
  }

  Future<void> _announceFeature(String title, String message) async {
    setState(() {
      _statusMessage = '$title: $message';
    });
    await _ttsService.speak(message);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CameraPreviewWidget(
                cameraService: _cameraService,
                onRetryPermission: _cameraService.initialize,
              ),
              const SizedBox(height: 16),
              Semantics(
                liveRegion: true,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.colorScheme.secondary.withValues(alpha: 0.7),
                    ),
                  ),
                  child: Text(
                    _statusMessage,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FeatureCard(
                title: 'Detect Objects',
                subtitle: 'Identify nearby objects and potential obstacles',
                icon: Icons.center_focus_strong_rounded,
                onTap: () => _announceFeature(
                  'Detect Objects',
                  'Object detection module is ready for integration.',
                ),
              ),
              const SizedBox(height: 12),
              FeatureCard(
                title: 'Read Text',
                subtitle: 'Capture and read printed text aloud',
                icon: Icons.text_fields_rounded,
                onTap: () => _announceFeature(
                  'Read Text',
                  'OCR text reading module is ready for integration.',
                ),
              ),
              const SizedBox(height: 12),
              FeatureCard(
                title: 'Describe Surroundings',
                subtitle: 'Get an AI description of the current scene',
                icon: Icons.visibility_rounded,
                onTap: () => _announceFeature(
                  'Describe Surroundings',
                  'Scene understanding module is ready for integration.',
                ),
              ),
              const SizedBox(height: 12),
              FeatureCard(
                title: 'Navigation Assistance',
                subtitle: 'Receive directional obstacle guidance',
                icon: Icons.directions_walk_rounded,
                onTap: () => _announceFeature(
                  'Navigation Assistance',
                  'Navigation assistance module is ready for integration.',
                ),
              ),
              const SizedBox(height: 16),
              AccessibleButton(
                label: 'Voice Assistant',
                semanticHint: 'Activate voice commands',
                icon: Icons.mic_rounded,
                onPressed: () => _announceFeature(
                  'Voice Assistant',
                  'Listening for voice commands is ready for integration.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
