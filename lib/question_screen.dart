import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ucis_app/config/video_content_widget.dart';
import 'package:ucis_app/constants/app_colors.dart';

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class QuestionScreen extends StatefulWidget {
  @override
  _QuestionScreenState createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int currentQuestion = 7;
  int totalQuestions = 20;
  bool isRecording = false;
  bool isUploading = false;
  String? transcriptionText;

  final AudioRecorder record = AudioRecorder();
  String? filePath;

  Future<void> requestPermissions() async {
    bool hasPermission = await record.hasPermission();
    if (!hasPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Microphone permission is required.")),
      );
    }
  }

  Future<void> startRecording() async {
    final directory = await getApplicationDocumentsDirectory();
    filePath =
        '${directory.path}/audio_${DateTime.now().millisecondsSinceEpoch}.wav';

    if (await record.hasPermission()) {
      await record.start(const RecordConfig(), path: filePath ?? '');
    }
  }

  Future<void> stopRecording() async {
    await record.stop();
  }

  Future<void> sendAudioFile(String path) async {
    final dio = Dio();
    final file = File(path);

    if (!file.existsSync()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Recorded file not found.")));
      return;
    }

    setState(() {
      isUploading = true;
      transcriptionText = null;
    });

    String fileName = file.path.split('/').last;
    FormData formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path, filename: fileName),
    });

    try {
      final response = await dio.post(
        'https://101a-49-244-87-33.ngrok-free.app/transcribe',
        data: formData,
        options: Options(headers: {"Content-Type": "multipart/form-data"}),
      );

      setState(() {
        transcriptionText = response.data['transcription'];
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Audio uploaded successfully.")));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to upload audio.")));
    } finally {
      setState(() {
        isUploading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Column(
            children: [
              _buildQuestionHeader(),
              SizedBox(height: 24),
              VideoQuestionWidget(),
              SizedBox(height: 24),
              _buildAnswerOptions(),
              SizedBox(height: 24),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildQuestionHeader() {
    return Column(
      children: [
        Text(
          'Question $currentQuestion of $totalQuestions',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryDark,
          ),
        ),
        SizedBox(height: 16),
        Text(
          'What is the supreme law of the land?',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textDark,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildAnswerOptions() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () async {
              HapticFeedback.lightImpact();

              if (!isRecording) {
                await requestPermissions();
                await startRecording();
              } else {
                await stopRecording();
              }

              setState(() {
                isRecording = !isRecording;
              });
            },
            icon: Icon(
              isRecording ? Icons.stop : Icons.mic,
              color: AppColors.textLight,
            ),
            label: Text(
              isRecording ? 'Stop' : 'Record',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textLight,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  isRecording ? AppColors.error : AppColors.primary,
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () async {
              if (filePath == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("No recording to upload")),
                );
                return;
              }

              await sendAudioFile(filePath!);
            },
            icon: Icon(Icons.upload, color: AppColors.textLight),
            label:
                isUploading
                    ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: AppColors.textLight,
                        strokeWidth: 2,
                      ),
                    )
                    : Text(
                      'Upload',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textLight,
                      ),
                    ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondary,
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(height: 16),
        if (transcriptionText != null)
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Answer:", style: TextStyle(color: Colors.black)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    transcriptionText!,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textDark,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Answer submitted!')));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.textLight,
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
            ),
            child: Text(
              'Submit Answer',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              setState(() {
                if (currentQuestion < totalQuestions) currentQuestion++;
              });
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: BorderSide(color: AppColors.primary),
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Skip Question',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavigation() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildNavItem(Icons.home, 0),
        _buildNavItem(Icons.help_outline, 1),
        _buildNavItem(Icons.chat_bubble_outline, 2),
        _buildNavItem(Icons.person, 3),
      ],
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    bool isActive = index == 0;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.transparent,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Icon(
        icon,
        color: isActive ? Colors.white : Colors.grey[600],
        size: 24,
      ),
    );
  }
}
