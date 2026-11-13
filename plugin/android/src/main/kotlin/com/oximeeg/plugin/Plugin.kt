package com.oximeeg.plugin

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** Plugin */
class Plugin :
    FlutterPlugin,
    PluginApi {
    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        PluginApi.setUp(flutterPluginBinding.binaryMessenger, this)
    }

    override fun getPlatformVersion(): String = "Android ${android.os.Build.VERSION.RELEASE}"

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        PluginApi.setUp(binding.binaryMessenger, null)
    }
}
