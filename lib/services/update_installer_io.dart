import 'dart:io';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

Future<void> installUpdate(String url) async {
  try {
    final dir = await getExternalStorageDirectory();
    final filePath = '${dir!.path}/update.apk';
    final file = File(filePath);

    // Téléchargement
    final response = await http.get(Uri.parse(url));
    await file.writeAsBytes(response.bodyBytes);

    // Installation
    await OpenFilex.open(filePath);
  } catch (e) {
    debugPrint('Erreur update: $e');
  }
}
