import 'package:audioplayers/audioplayers.dart';
import 'package:bakulfresh/model/home/home_response.dart';

class AudioPlayerService {
  AudioPlayer? _audioPlayer;
  bool _isPlaying = false;

  AudioPlayerService._privateConstructor();

  static final AudioPlayerService _instance = AudioPlayerService._privateConstructor();

  factory AudioPlayerService() {
    return _instance;
  }

  Future<void> init() async {
    _audioPlayer = AudioPlayer();
  }

  Future<void> playLocalAudio(MembershipOffer? membershipOffer) async {
    if (_audioPlayer == null) {
      await init();
    }

    if (_isPlaying) {
      await _audioPlayer?.stop();
      _isPlaying = false;
    } else {
      var audio = "";
      if(membershipOffer?.title?.toLowerCase() == "single") {
        audio = "audio/timeline_single.mp4";
      } else if(membershipOffer?.title?.toLowerCase() == "couple"){
        audio = "audio/timeline_couple.mp4";
      } else if(membershipOffer?.title?.toLowerCase() == "family"){
        audio = "audio/timeline_family.mp4";
      }
      await _audioPlayer?.play(AssetSource(audio));
      _isPlaying = true;
    }
  }

  bool get isPlaying => _isPlaying;
}
