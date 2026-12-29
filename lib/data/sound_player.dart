import 'package:audioplayers/audioplayers.dart';

class SoundPlayer {
  SoundPlayer._();

  static final AudioPlayer _player = AudioPlayer();

  static Future<void> play(String name) async {
    try {
      await _player.stop();
      await _player.play(AssetSource('sounds/$name.wav'));
    } catch (_) {
      // Tests and some browsers can skip audio without blocking the round.
    }
  }
}
