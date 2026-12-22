import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The small native channel in MainActivity.kt.
abstract class AppPlatform {
  /// Opens another app by package name; false if it isn't installed.
  Future<bool> openApp(String package);

  /// Lets the user pick a file and returns its text, or null if cancelled.
  Future<String?> pickTextFile();

  /// Lets the user pick a folder the app may write to (kept across
  /// restarts); null if cancelled.
  Future<({String uri, String name})?> pickFolder();

  /// Whether the app may still write to the folder [uri].
  Future<bool> folderWritable(String uri);

  /// Writes a new file [name] into the folder [folderUri]; throws on error.
  Future<void> writeFile(String folderUri, String name, Uint8List bytes);
}

class ChannelPlatform implements AppPlatform {
  const ChannelPlatform();
  static const _channel = MethodChannel('gym/platform');

  @override
  Future<bool> openApp(String package) async {
    try {
      return await _channel.invokeMethod<bool>('openApp', package) ?? false;
    } on PlatformException catch (e) {
      debugPrint('openApp failed: $e');
      return false;
    }
  }

  @override
  Future<String?> pickTextFile() =>
      _channel.invokeMethod<String>('pickTextFile');

  @override
  Future<({String uri, String name})?> pickFolder() async {
    final m = await _channel.invokeMapMethod<String, String>('pickFolder');
    return m == null ? null : (uri: m['uri']!, name: m['name']!);
  }

  @override
  Future<bool> folderWritable(String uri) async =>
      await _channel.invokeMethod<bool>('folderWritable', uri) ?? false;

  @override
  Future<void> writeFile(String folderUri, String name, Uint8List bytes) =>
      _channel.invokeMethod<void>('writeFile', {
        'folder': folderUri,
        'name': name,
        'mime': 'application/zip',
        'bytes': bytes,
      });
}
