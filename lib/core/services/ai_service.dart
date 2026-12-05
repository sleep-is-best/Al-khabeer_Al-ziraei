import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import '../models/ai_model.dart';
import '../database/repositories/ai_model_repository.dart';
import '../utils/logger.dart';

class AIService {
  final AIModelRepository _aiModelRepository;
  Interpreter? _interpreter;
  AIModel? _currentModel;
  
  static const int inputSize = 224;

  AIService(this._aiModelRepository);

  Future<void> initialize() async {
    await loadLatestModel();
  }

  Future<void> loadLatestModel() async {
    try {
      _currentModel = await _aiModelRepository.getLatestModel();
      if (_currentModel != null && _currentModel!.filePath != null) {
        _interpreter = Interpreter.fromFile(File(_currentModel!.filePath!));
      } else {
        _interpreter = await Interpreter.fromAsset('assets/ai_models/plant_disease_model.tflite');
      }
      AppLogger.i('AI Model loaded successfully');
    } catch (e) {
      AppLogger.e('Error loading AI model', e);
    }
  }

  Future<List<Prediction>> runInference(File imageFile) async {
    try {
      if (_interpreter == null) {
        await initialize();
      }
      
      if (_interpreter == null) {
        throw Exception('Failed to initialize AI Interpreter');
      }

      // 1. Preprocess image in a separate isolate to avoid OOM on main thread
      final input = await compute(preprocessImageIsolate, imageFile.path);

      // 2. Prepare output buffer
      final outputShape = _interpreter!.getOutputTensor(0).shape;
      final numClasses = outputShape[1];
      var output = List<double>.filled(numClasses, 0).reshape([1, numClasses]);

      // 3. Run inference
      _interpreter!.run(input, output);

      // 4. Post-process results
      final List<double> probabilities = List<double>.from(output[0]);
      return _processProbabilities(probabilities);
    } catch (e, st) {
      AppLogger.e('Inference error', e, st);
      rethrow;
    }
  }

  Future<List<Prediction>> _processProbabilities(List<double> probabilities) async {
    List<Prediction> predictions = [];
    
    for (int i = 0; i < probabilities.length; i++) {
      if (probabilities[i] > 0.05) { 
        final modelClass = _currentModel != null 
            ? await _aiModelRepository.getClassByIndex(_currentModel!.id, i)
            : null;
        
        predictions.add(Prediction(
          classIndex: i,
          confidence: probabilities[i],
          labelEn: modelClass?.labelEn ?? 'Unknown $i',
          labelAr: modelClass?.labelAr ?? 'غير معروف $i',
          diseaseId: modelClass?.diseaseId,
        ));
      }
    }

    predictions.sort((a, b) => b.confidence.compareTo(a.confidence));
    return predictions;
  }

  void dispose() {
    _interpreter?.close();
  }
}

/// Independent function for compute isolate
Uint8List preprocessImageIsolate(String filePath) {
  final file = File(filePath);
  final imageData = file.readAsBytesSync();
  
  img.Image? image = img.decodeImage(imageData);
  if (image == null) throw Exception('Unable to decode image');

  // Efficiently resize
  img.Image resizedImage = img.copyResize(
    image,
    width: AIService.inputSize,
    height: AIService.inputSize,
    interpolation: img.Interpolation.linear,
  );

  // Use Float32List for model input
  var buffer = Float32List(1 * AIService.inputSize * AIService.inputSize * 3);
  var index = 0;
  
  for (var y = 0; y < AIService.inputSize; y++) {
    for (var x = 0; x < AIService.inputSize; x++) {
      final pixel = resizedImage.getPixel(x, y);
      buffer[index++] = pixel.r / 255.0;
      buffer[index++] = pixel.g / 255.0;
      buffer[index++] = pixel.b / 255.0;
    }
  }

  return buffer.buffer.asUint8List();
}

class Prediction {
  final int classIndex;
  final double confidence;
  final String labelEn;
  final String labelAr;
  final String? diseaseId;

  Prediction({
    required this.classIndex,
    required this.confidence,
    required this.labelEn,
    required this.labelAr,
    this.diseaseId,
  });
}
