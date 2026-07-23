import 'dart:typed_data';

import '../../../core/network/result.dart';

abstract interface class AudioGeneratorService {
  Future<Result<Uint8List>> generateNarration({
    required String text,
    required String voiceId,
  });
}
