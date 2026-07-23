import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/network/failure.dart';
import '../../../core/network/result.dart';
import '../domain/audio_storage_service.dart';

class SupabaseAudioStorageService implements AudioStorageService {
  const SupabaseAudioStorageService(this._client);

  final SupabaseClient _client;

  static const _bucket = 'story-audio';
  static const _signedUrlExpirySeconds = 3600;

  @override
  Future<Result<String>> uploadNarration({
    required String userId,
    required String storyId,
    required Uint8List bytes,
  }) async {
    try {
      final path = '$userId/$storyId.mp3';
      await _client.storage
          .from(_bucket)
          .uploadBinary(
            path,
            bytes,
            fileOptions: const FileOptions(
              contentType: 'audio/mpeg',
              upsert: true,
            ),
          );
      return Ok(path);
    } on StorageException catch (error) {
      return Err(ServerFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }

  @override
  Future<Result<String>> getPlaybackUrl(String path) async {
    try {
      final signedUrl = await _client.storage
          .from(_bucket)
          .createSignedUrl(path, _signedUrlExpirySeconds);
      return Ok(signedUrl);
    } on StorageException catch (error) {
      return Err(ServerFailure(error.message));
    } catch (_) {
      return const Err(UnknownFailure());
    }
  }
}
