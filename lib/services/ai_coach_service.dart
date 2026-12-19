import 'dart:async';
import 'package:flutter/services.dart';
import 'ai_context_builder.dart';

class ChatMessage {
  ChatMessage({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  String text;
  final bool isUser;
  final DateTime timestamp;
}

class AiCoachService {
  AiCoachService._() {
    _initStream();
  }

  static final AiCoachService instance = AiCoachService._();

  static const _methodChannel = MethodChannel('fitora/ai_coach');

  final List<ChatMessage> _messages = [];
  List<ChatMessage> get messages => List.unmodifiable(_messages);

  bool _isGenerating = false;
  bool get isGenerating => _isGenerating;

  bool _isDownloading = false;
  bool get isDownloading => _isDownloading;

  double _downloadProgress = 0.0;
  double get downloadProgress => _downloadProgress;

  double _totalRamGb = 4.0;
  double get totalRamGb => _totalRamGb;

  String _recommendedModel = 'Qwen2.5-0.5B';
  String get recommendedModel => _recommendedModel;

  String _selectedModel = 'Qwen2.5-0.5B';
  String get selectedModel => _selectedModel;

  final _streamController = StreamController<String>.broadcast();
  Stream<String> get tokenStream => _streamController.stream;

  final _downloadController = StreamController<double>.broadcast();
  Stream<double> get downloadStream => _downloadController.stream;

  Future<void> initialize() async {
    try {
      final ramInfo = await _methodChannel.invokeMapMethod<String, dynamic>('getDeviceRam');
      if (ramInfo != null) {
        _totalRamGb = (ramInfo['totalRamGb'] as num?)?.toDouble() ?? 4.0;
        _recommendedModel = (ramInfo['recommendedModel'] as String?) ?? 'Qwen2.5-0.5B';
        _selectedModel = _recommendedModel;
      }
    } catch (_) {}
  }

  void _initStream() {
    _methodChannel.setMethodCallHandler((call) async {
      if (call.method == 'onToken') {
        final token = call.arguments as String;
        if (_messages.isNotEmpty && !_messages.last.isUser) {
          _messages.last.text += token;
        }
        _streamController.add(token);
      } else if (call.method == 'onComplete') {
        _isGenerating = false;
        _streamController.add('[DONE]');
      } else if (call.method == 'onError') {
        _isGenerating = false;
        final error = (call.arguments as String?) ?? 'Unknown Error';
        if (_messages.isNotEmpty && !_messages.last.isUser) {
          _messages.last.text = 'Error: $error';
        }
        _streamController.add('[ERROR: $error]');
      }
    });
  }

  Future<bool> checkModelDownloaded(String modelName) async {
    try {
      final exists = await _methodChannel.invokeMethod<bool>('checkModelAvailable', {'model': modelName});
      return exists ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> downloadModel(String modelName) async {
    if (_isDownloading) return;
    _isDownloading = true;
    _downloadProgress = 0.0;

    final isAdvanced = modelName.contains('1.5B') || modelName.contains('2B');
    final url = isAdvanced
        ? 'https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf'
        : 'https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/qwen2.5-0.5b-instruct-q4_k_m.gguf';

    try {
      final downloadId = await _methodChannel.invokeMethod<int>('startBackgroundDownload', {
        'model': modelName,
        'url': url,
      });

      if (downloadId != null && downloadId > 0) {
        while (_isDownloading) {
          await Future.delayed(const Duration(milliseconds: 1000));
          final progress = await _methodChannel.invokeMethod<double>('getDownloadProgress', {
            'downloadId': downloadId,
          });

          if (progress != null && progress > 0) {
            _downloadProgress = progress;
            _downloadController.add(_downloadProgress);
            if (progress >= 1.0) {
              break;
            }
          }
        }
      }
    } catch (e) {
      _downloadController.addError(e);
    } finally {
      _isDownloading = false;
    }
  }

  void cancelDownload() {
    _isDownloading = false;
    _downloadProgress = 0.0;
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || _isGenerating) return;

    final userMsg = ChatMessage(text: text.trim(), isUser: true);
    _messages.add(userMsg);

    final aiMsg = ChatMessage(text: '', isUser: false);
    _messages.add(aiMsg);

    _isGenerating = true;

    final systemPrompt = AiContextBuilder.buildSystemPrompt();

    try {
      await _methodChannel.invokeMethod('generateStream', {
        'prompt': text.trim(),
        'systemPrompt': systemPrompt,
        'model': _selectedModel,
      });
    } catch (e) {
      _isGenerating = false;
      aiMsg.text = 'Error: Could not reach AI engine ($e)';
      _streamController.add('[ERROR]');
    }
  }

  void cancel() {
    try {
      _methodChannel.invokeMethod('cancelGeneration');
    } catch (_) {}
    _isGenerating = false;
  }

  void clearHistory() {
    _messages.clear();
  }

  void setModel(String model) {
    _selectedModel = model;
  }
}
