import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/offline_audio_repository.dart';

class OfflineAudioRepositoryImpl implements OfflineAudioRepository {
  OfflineAudioRepositoryImpl(this._preferences);

  final SharedPreferences _preferences;

  static const _downloadedIdsKey = 'downloaded_story_ids';

  Set<String> get _downloadedIds =>
      _preferences.getStringList(_downloadedIdsKey)?.toSet() ?? <String>{};

  @override
  bool isDownloaded(String storyId) => _downloadedIds.contains(storyId);

  @override
  Future<String?> localPathIfDownloaded(String storyId) async {
    if (!isDownloaded(storyId)) return null;
    final path = await _localPath(storyId);
    return File(path).existsSync() ? path : null;
  }

  @override
  Future<void> download(String storyId, Uint8List bytes) async {
    final path = await _localPath(storyId);
    await File(path).writeAsBytes(bytes);
    final ids = _downloadedIds..add(storyId);
    await _preferences.setStringList(_downloadedIdsKey, ids.toList());
  }

  Future<String> _localPath(String storyId) async {
    final documentsDir = await getApplicationDocumentsDirectory();
    final audioDir = Directory('${documentsDir.path}/story_audio');
    if (!audioDir.existsSync()) {
      audioDir.createSync(recursive: true);
    }
    return '${audioDir.path}/$storyId.mp3';
  }
}
