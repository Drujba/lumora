import 'dart:typed_data';

import '../../../core/network/result.dart';

abstract interface class AudioStorageService {
  /// Uploads narration audio and returns its storage path.
  Future<Result<String>> uploadNarration({
    required String userId,
    required String storyId,
    required Uint8List bytes,
  });

  /// Returns a short-lived signed URL for the given storage path.
  Future<Result<String>> getPlaybackUrl(String path);
}
