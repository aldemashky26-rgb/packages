// Interfaces
import 'dart:typed_data';
import 'dart:ui';

abstract class ImageProcessor {
  Future<Uint8List> compress(Uint8List image, {int quality});
  Future<Uint8List> resize(Uint8List image, {int? width, int? height});
  Future<Uint8List> crop(Uint8List image, Rect region);
  Future<String> saveToFile(Uint8List image, String path);
}