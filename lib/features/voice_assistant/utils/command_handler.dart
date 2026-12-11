/// Supported voice commands for VisionAssist.
enum AssistantCommand {
  detectObjects,
  readText,
  describeScene,
  navigate,
  stop,
  unknown,
}

/// Maps spoken phrases to [AssistantCommand] actions.
///
/// Assigned to: Member 4 (Voice Assistant and Navigation).
class CommandHandler {
  CommandHandler._();

  /// Parses [spokenText] into a known [AssistantCommand].
  static AssistantCommand parse(String spokenText) {
    final normalized = spokenText.toLowerCase().trim();

    if (normalized.contains('object') || normalized.contains('detect')) {
      return AssistantCommand.detectObjects;
    }
    if (normalized.contains('read') || normalized.contains('text')) {
      return AssistantCommand.readText;
    }
    if (normalized.contains('describe') ||
        normalized.contains('scene') ||
        normalized.contains('surroundings')) {
      return AssistantCommand.describeScene;
    }
    if (normalized.contains('navigate') ||
        normalized.contains('obstacle') ||
        normalized.contains('way')) {
      return AssistantCommand.navigate;
    }
    if (normalized.contains('stop') || normalized.contains('cancel')) {
      return AssistantCommand.stop;
    }

    return AssistantCommand.unknown;
  }

  // TODO(member-4): Add fuzzy matching and multi-turn voice confirmation prompts.
}
