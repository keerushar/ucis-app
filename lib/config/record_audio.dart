import 'package:path_provider/path_provider.dart';

import 'package:record/record.dart';

final record = AudioRecorder();
String? filePath;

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
