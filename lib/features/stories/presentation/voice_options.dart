/// A single narration voice offered in the app.
class VoiceOption {
  const VoiceOption({required this.id, required this.elevenLabsVoiceId});

  /// Friendly, in-app display name.
  final String id;

  /// ElevenLabs premade voice id. These four ship with every ElevenLabs
  /// account by default — swap them out in one place if yours differ.
  final String elevenLabsVoiceId;
}

const List<VoiceOption> voiceOptions = [
  VoiceOption(id: 'Warm & Gentle', elevenLabsVoiceId: 'EXAVITQu4vr4xnSDxMaL'),
  VoiceOption(id: 'Calm Narrator', elevenLabsVoiceId: '21m00Tcm4TlvDq8ikWAM'),
  VoiceOption(id: 'Deep & Soothing', elevenLabsVoiceId: 'ErXwobaYiN019PkySvjV'),
];
