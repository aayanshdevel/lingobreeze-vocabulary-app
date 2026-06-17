import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'word_model.dart';

final vocabularyProvider = FutureProvider<List<Word>>((ref) async {
  final response = await http.get(Uri.parse('http://localhost:5000/words'));

  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);
    return data.map((json) => Word.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load words from the server');
  }
});