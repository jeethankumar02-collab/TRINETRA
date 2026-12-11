import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../services/camera_service.dart';

/// Displays the live camera feed or an accessible status/permission prompt.
class CameraPreviewWidget extends StatelessWidget {
  final CameraService cameraService;
  final VoidCallback onRetryPermission;

  const CameraPreviewWidget({
    super.key,
    required this.cameraService,
    required this.onRetryPermission,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: cameraService,
      builder: (context, _) {
        return Semantics(
          label: 'Live camera preview area',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
            child: Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.6),
                  width: 2,
                ),
              ),
              child: _buildBody(context, theme),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, ThemeData theme) {
    if (cameraService.isInitializing) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Initializing camera...'),
          ],
        ),
      );
    }

    final controller = cameraService.controller;
    if (cameraService.isInitialized && controller != null) {
      return FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: controller.value.previewSize?.height ?? 320,
          height: controller.value.previewSize?.width ?? 220,
          child: CameraPreview(controller),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.videocam_off_rounded,
            size: 40,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 8),
          Text(
            cameraService.errorMessage ?? 'Camera preview unavailable.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: onRetryPermission,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Enable Camera'),
          ),
        ],
      ),
    );
  }
}
