
import 'dart:async';

import 'package:bakulfresh/model/home/home_response.dart';
import 'package:bakulfresh/utils/common.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerService extends StatefulWidget {

  final String? videoUrl;
  VideoPlayerService(this.videoUrl);

  @override
  State<StatefulWidget> createState() {
    return _VideoPlayerService();
  }

}

class _VideoPlayerService extends State<VideoPlayerService> {

  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;
  static VideoPlayerService? instance;
  bool isMuted = false;
  late bool _isPlaying;
  late bool _isMuted;
  late bool _isVisible = false;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    if(widget.videoUrl == null){
      Common.showToast("video url can't be blank");
      _isPlaying = false;
      _isMuted = false;
    } else {
      print("video player initialized");
      _controller = VideoPlayerController.network(widget.videoUrl!);
      _initializeVideoPlayerFuture = _controller.initialize();
      _controller.play();
      _isPlaying = true;
      _isMuted = false;
    }
  }

  @override
  Widget build(BuildContext context) {

    return play();
  }

  play() {
    return Center(
      child: FutureBuilder(
        future: _initializeVideoPlayerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return InkWell(
              onTap: (){
                setState(() {
                  timer?.cancel();
                  _isVisible = true;
                  startTimer();
                });
              },
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: <Widget>[
                        VideoPlayer(_controller),
                        // _ControlsOverlay(controller: _controller),
                        // Overlay(_controller,)
                        VideoProgressIndicator(_controller, allowScrubbing: true),
                      ],
                    ),
                  ),
                  Positioned(
                      bottom: 0,
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Visibility(
                        visible: _isVisible,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipOval(
                              child: Material(
                                color: Colors.transparent,
                                child: FloatingActionButton(
                                  onPressed: () {
                                    setState(() {
                                      if (_isPlaying) {
                                        _controller.pause();
                                      } else {
                                        _controller.play();
                                      }
                                      _isPlaying = !_isPlaying;
                                    });
                                  },
                                  child: Icon(
                                    _isPlaying ? Icons.pause : Icons.play_arrow,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            ClipOval(
                              child: Material(
                                color: Colors.transparent,
                                child: FloatingActionButton(
                                  onPressed: () {
                                    setState(() {
                                      _isMuted = !_isMuted;
                                      _controller.setVolume(_isMuted ? 0.0 : 1.0);
                                    });
                                  },
                                  child: Icon(
                                    _isMuted ? Icons.volume_off : Icons.volume_up,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                  )
                ],
              ),
            );
            Center(
              child: _controller.value.isInitialized ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),) : CircularProgressIndicator(),
            );
            /*return Column(
                children: [
                  AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                  *//*IconButton(
                    icon: Icon(isMuted ? Icons.volume_off : Icons.volume_up),
                    onPressed: () {
                      setState(() {
                        isMuted = !isMuted;
                        _controller.setVolume(isMuted ? 0.0 : 1.0);
                      });
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: Icon(
                            _controller.value.isPlaying ? Icons.pause : Icons
                                .play_arrow),
                        onPressed: () {
                          setState(() {
                          if (_controller.value.isPlaying) {
                            _controller.pause();
                          } else {
                            _controller.play();
                          }
                          });
                        },
                      ),
                    ],
                  ),*//*
                ],
              );*/
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  void startTimer() {
    const oneSec = Duration(seconds: 2);
    timer = Timer.periodic(
      oneSec, (Timer timer) {
        setState(() {
          _isVisible = false;
        });
        },
    );
  }

}
