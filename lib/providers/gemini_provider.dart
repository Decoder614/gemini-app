import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:gemini_app/data/repositories/gemini_repository.dart';

class GeminiProvider extends ChangeNotifier {
  final _geminiRepository = GeminiRepository();

  String _response = "";
  String get response => _response;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> sendMessage(String message) async {
    _isLoading = true;
    notifyListeners();
    try {
      _response = await _geminiRepository.sendMessage(message);
      log(_response);
    } catch (e) {
      _response = "Error: ${e.toString()}";
      log(_response);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
