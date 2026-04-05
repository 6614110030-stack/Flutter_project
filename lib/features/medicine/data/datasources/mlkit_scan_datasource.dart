import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

abstract class MlKitScanDataSource {
  Future<String> scanText(String imagePath);
}

class MlKitScanDataSourceImpl implements MlKitScanDataSource {
  @override
  Future<String> scanText(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    final textRecognizer = TextRecognizer();
    final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);
    await textRecognizer.close();
    return recognizedText.text;
  }
}
