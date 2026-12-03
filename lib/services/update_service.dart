import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

import 'update_installer_io.dart'
    if (dart.library.js_interop) 'update_installer_web.dart';

class UpdateService {
  Future<Map<String, dynamic>?> checkForUpdate() async {
    try {
      if (kIsWeb) return {'needsUpdate': false};

      // 1. Récupérer la version actuelle de l'app
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version;

      // 2. Récupérer la version en ligne
      final response = await http.get(Uri.parse('https://teamkarmagrippa-backend.onrender.com/api/version'));
      if (response.statusCode != 200) return null;

      final data = jsonDecode(response.body);
      final String latestVersion = data['latestVersion'];
      final String downloadUrl = data['downloadUrl'];

      // 3. Comparer les versions
      if (latestVersion != currentVersion) {
        return {
          'needsUpdate': true,
          'latestVersion': latestVersion,
          'downloadUrl': downloadUrl,
        };
      }
      return {'needsUpdate': false};
    } catch (e) {
      return null; // Si erreur réseau, on ignore
    }
  }

  Future<void> downloadAndInstall(String url) => installUpdate(url);
}
