import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'plugin_pigeon.dart';

abstract class PluginPlatform extends PlatformInterface {
  /// Constructs a PluginPlatform.
  PluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static PluginPlatform _instance = PigeonPlugin();

  /// The instance of [PluginPlatform] to use.
  ///
  /// Defaults to [PigeonPlugin].
  static PluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [PluginPlatform] when
  /// they register themselves.
  static set instance(PluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
