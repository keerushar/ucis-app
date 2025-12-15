import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'package:flutter/foundation.dart';

class VideoQuestionWidget extends StatefulWidget {
  const VideoQuestionWidget({Key? key}) : super(key: key);

  @override
  State<VideoQuestionWidget> createState() => _VideoQuestionWidgetState();
}

class _VideoQuestionWidgetState extends State<VideoQuestionWidget> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();

    // Check if platform supports video player
    if (kIsWeb) {
      _errorMessage = 'Video player not fully supported on web platform';
    } else {
      _initializeVideo();
    }
  }

  Future<void> _initializeVideo() async {
    try {
      _controller = VideoPlayerController.asset('assets/video/Video3.mp4');
      await _controller!.initialize();

      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      print('Video initialization error: $e');
      if (mounted) {
        setState(() {
          _errorMessage = 'Failed to load video: ${e.toString()}';
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show error message if there's an error
    if (_errorMessage != null) {
      return Container(
        height: 200,
        width: 500,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.video_file, size: 48, color: Colors.grey[600]),
              SizedBox(height: 8),
              Text(
                'Video Preview',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              SizedBox(height: 4),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
              if (!kIsWeb) ...[
                SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _errorMessage = null;
                      _isInitialized = false;
                    });
                    _initializeVideo();
                  },
                  child: Text('Retry'),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return _isInitialized && _controller != null
        ? SizedBox(
          height: 300,
          width: 300,
          child: AspectRatio(
            aspectRatio: _controller!.value.aspectRatio,
            child: Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(_controller!),
                IconButton(
                  icon: Icon(
                    _controller!.value.isPlaying
                        ? Icons.pause_circle_outline
                        : Icons.play_circle_outline,
                    size: 64,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _controller!.value.isPlaying
                          ? _controller!.pause()
                          : _controller!.play();
                    });
                  },
                ),
              ],
            ),
          ),
        )
        : Container(
          height: 200,
          child: Center(child: CircularProgressIndicator()),
        );
  }
}
