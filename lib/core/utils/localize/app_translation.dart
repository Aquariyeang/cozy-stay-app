import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AppTranslation extends Translations {
  static Map<String, Map<String, String>> _keys = {};
  static Future<void> load() async {
    _keys['en_US'] = await _loadJson('assets/localization/en_US.json');
    _keys['km_KH'] = await _loadJson('assets/localization/km_KH.json');
  }

  static Future<Map<String, String>> _loadJson(String path) async {
    final jsonString = await rootBundle.loadString(path);
    final Map<String, dynamic> jsonMap = json.decode(jsonString);
    return jsonMap.map((k, v) => MapEntry(k, v.toString()));
  }

  @override
  Map<String, Map<String, String>> get keys => _keys;
}
