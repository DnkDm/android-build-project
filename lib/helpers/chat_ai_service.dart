// lib/services/chat_ai_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

/// One turn of chat history.
class ChatTurn {
  final String role; // 'user' | 'assistant'
  final String content;
  const ChatTurn(this.role, this.content);

  Map<String, String> toJson() => {'role': role, 'content': content};
}

/// Thrown when the API fails or returns an unexpected payload.
class ChatAIException implements Exception {
  final String message;
  final int? statusCode;
  ChatAIException(this.message, {this.statusCode});
  @override
  String toString() => 'ChatAIException($statusCode): $message';
}

/// Lightweight service for Together.xyz chat completions.
class ChatAIService {
  static const String _endpoint =
      'https://api.together.xyz/v1/chat/completions';

  final String model;
  final http.Client _client;

  /// Example model: 'meta-llama/Llama-3.3-70B-Instruct-Turbo'
  ChatAIService({
    this.model = 'meta-llama/Llama-3.3-70B-Instruct-Turbo',
    http.Client? client,
  }) : _client = client ?? http.Client();

  /// Sends a message with optional [systemPrompt] and short [history]
  /// and returns the assistant reply as String.
  ///
  /// [history] should be last few turns only (Together cost control).
  /// Example:
  ///   history: [ChatTurn('assistant', 'Hi!'), ChatTurn('user', 'Hello')]
  Future<String> getAnswer({
    required String userMessage,
    String? systemPrompt,
    List<ChatTurn> history = const [],
    int maxTokens = 400,
    double temperature = 0.7,
  }) async {
    final messages = <Map<String, String>>[];

    if (systemPrompt != null && systemPrompt.trim().isNotEmpty) {
      messages.add({'role': 'system', 'content': systemPrompt.trim()});
    }
    messages.addAll(history.map((t) => t.toJson()));
    messages.add({'role': 'user', 'content': userMessage});

    final uri = Uri.parse(_endpoint);
    final body = jsonEncode({
      'model': model,
      'messages': messages,
      'max_tokens': maxTokens,
      'temperature': temperature,
      'stream': false,
    });

    final res = await _client.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization':
            'Bearer 7768276dc063ca24090314572a774a9abba9872fc511d421559c85f9b431e794',
      },
      body: body,
    );

    if (res.statusCode != 200) {
      throw ChatAIException(
        'HTTP ${res.statusCode}: ${res.body}',
        statusCode: res.statusCode,
      );
    }

    final data = jsonDecode(res.body);
    try {
      final reply = (data['choices'][0]['message']['content'] as String).trim();
      if (reply.isEmpty) {
        throw const FormatException('Empty reply');
      }
      return reply;
    } catch (e) {
      throw ChatAIException('Bad payload: $e\n${res.body}');
    }
  }

  void close() => _client.close();
}
