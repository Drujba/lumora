import 'dart:typed_data';

abstract interface class OfflineAudioRepository {
  bool isDownloaded(String storyId);

  /// Returns the local file path if [storyId]'s audio was downloaded and
  /// the file still exists on disk, `null` otherwise.
  Future<String?> localPathIfDownloaded(String storyId);

  Future<void> download(String storyId, Uint8List bytes);
}
