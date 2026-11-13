import 'package:flutter/foundation.dart';

import 'plugin_platform_interface.dart';
import 'src/messages.g.dart';

/// An implementation of [PluginPlatform] that uses Pigeon, for
/// non-web platforms.
class PigeonPlugin extends PluginPlatform {
  /// Creates a new plugin implementation instance.
  PigeonPlugin({@visibleForTesting PluginApi? api})
    : _hostApi = api ?? PluginApi();

  final PluginApi _hostApi;

  @override
  Future<String?> getPlatformVersion() async {
    return _hostApi.getPlatformVersion();
  }
}
