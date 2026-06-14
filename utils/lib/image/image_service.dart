import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:utils/image/image_processor.dart';
import 'package:utils/image/image_exception.dart';
import 'package:image/image.dart' as img;

/// Implementation of [ImageProcessor] using Flutter image processing libraries.
///
/// This class provides image compression, resizing, cropping, and file saving
/// capabilities using the `image` package for decoding/encoding and
/// `flutter_image_compress` for compression.
class FlutterImageProcessor implements ImageProcessor {
  /// Decodes an image from bytes.
  ///
  /// Throws [ImageException] if decoding fails.
  img.Image _decodeImage(Uint8List image) {
    try {
      final decoded = img.decodeImage(image);
      if (decoded == null) {
        throw ImageException(
          message:
              'Failed to decode image: image format not supported or corrupted',
        );
      }
      return decoded;
    } catch (e) {
      if (e is ImageException) rethrow;
      throw ImageException(message: 'Image decoding failed', originalError: e);
    }
  }

  /// Detects the image format from bytes and returns the appropriate format string.
  ///
  /// Returns 'jpg' for JPEG images, 'png' for PNG images, or null if format
  /// cannot be determined.
  String? _detectFormat(Uint8List image) {
    if (image.length < 8) return null;

    // Check for JPEG signature (FF D8 FF)
    if (image[0] == 0xFF && image[1] == 0xD8 && image[2] == 0xFF) {
      return 'jpg';
    }

    // Check for PNG signature (89 50 4E 47 0D 0A 1A 0A)
    if (image.length >= 8 &&
        image[0] == 0x89 &&
        image[1] == 0x50 &&
        image[2] == 0x4E &&
        image[3] == 0x47) {
      return 'png';
    }

    return null;
  }

  /// Encodes an image to bytes in the specified format.
  ///
  /// Throws [ImageException] if encoding fails.
  Uint8List _encodeImage(img.Image image, {String? format}) {
    try {
      if (format == 'jpg' || format == 'jpeg') {
        return Uint8List.fromList(img.encodeJpg(image, quality: 95));
      } else {
        // Default to PNG
        return Uint8List.fromList(img.encodePng(image));
      }
    } catch (e) {
      throw ImageException(message: 'Failed to encode image', originalError: e);
    }
  }

  @override
  Future<Uint8List> compress(Uint8List image, {int? quality}) async {
    if (image.isEmpty) {
      throw ImageException(message: 'Cannot compress empty image');
    }

    // Validate quality parameter (default to 80 if not provided)
    final compressionQuality = quality ?? 80;
    if (compressionQuality < 0 || compressionQuality > 100) {
      throw ImageException(
        message: 'Quality must be between 0 and 100, got: $compressionQuality',
      );
    }

    try {
      // Use flutter_image_compress for efficient compression
      // It handles format detection and compression automatically
      final result = await FlutterImageCompress.compressWithList(
        image,
        quality: compressionQuality,
        minWidth: 800,
        minHeight: 600,
      );

      if (result.isEmpty) {
        throw ImageException(message: 'Compression resulted in empty image');
      }

      return result;
    } catch (e) {
      if (e is ImageException) rethrow;
      throw ImageException(
        message: 'Image compression failed',
        originalError: e,
      );
    }
  }

  @override
  Future<Uint8List> crop(Uint8List image, Rect region) async {
    if (image.isEmpty) {
      throw ImageException(message: 'Cannot crop empty image');
    }

    // Decode the image
    final decodedImage = _decodeImage(image);
    final originalFormat = _detectFormat(image);

    // Validate and convert crop region
    final left = region.left.toInt();
    final top = region.top.toInt();
    final width = region.width.toInt();
    final height = region.height.toInt();

    // Validate crop dimensions
    if (width <= 0 || height <= 0) {
      throw ImageException(
        message: 'Crop region must have positive width and height',
      );
    }

    // Ensure the cropping area is within bounds
    if (left < 0 ||
        top < 0 ||
        left + width > decodedImage.width ||
        top + height > decodedImage.height) {
      throw ImageException(
        message:
            'Crop region is out of bounds. '
            'Image size: ${decodedImage.width}x${decodedImage.height}, '
            'Crop region: ${left},${top} ${width}x${height}',
      );
    }

    try {
      // Crop the image
      final croppedImage = img.copyCrop(
        decodedImage,
        x: left,
        y: top,
        width: width,
        height: height,
      );

      // Encode back in the original format (or PNG as fallback)
      return _encodeImage(croppedImage, format: originalFormat);
    } catch (e) {
      if (e is ImageException) rethrow;
      throw ImageException(message: 'Image cropping failed', originalError: e);
    }
  }

  @override
  Future<Uint8List> resize(Uint8List image, {int? width, int? height}) async {
    if (image.isEmpty) {
      throw ImageException(message: 'Cannot resize empty image');
    }

    // Decode the image
    final decodedImage = _decodeImage(image);
    final originalFormat = _detectFormat(image);

    // Validate dimensions
    if (width != null && width <= 0) {
      throw ImageException(message: 'Width must be positive, got: $width');
    }
    if (height != null && height <= 0) {
      throw ImageException(message: 'Height must be positive, got: $height');
    }

    // If no width or height is specified, keep the original dimensions
    final newWidth = width ?? decodedImage.width;
    final newHeight = height ?? decodedImage.height;

    // Check if resize is actually needed
    if (newWidth == decodedImage.width && newHeight == decodedImage.height) {
      // No resize needed, return original
      return image;
    }

    try {
      // Resize the image
      final resizedImage = img.copyResize(
        decodedImage,
        width: newWidth,
        height: newHeight,
      );

      // Encode back in the original format (or PNG as fallback)
      return _encodeImage(resizedImage, format: originalFormat);
    } catch (e) {
      if (e is ImageException) rethrow;
      throw ImageException(message: 'Image resizing failed', originalError: e);
    }
  }

  @override
  Future<String> saveToFile(Uint8List image, String path) async {
    if (image.isEmpty) {
      throw ImageException(message: 'Cannot save empty image');
    }

    if (path.isEmpty) {
      throw ImageException(message: 'File path cannot be empty');
    }

    try {
      final file = File(path);

      // Ensure the parent directory exists
      final directory = file.parent;
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }

      // Write the image data to the file
      await file.writeAsBytes(image);

      return path;
    } catch (e) {
      if (e is ImageException) rethrow;
      throw ImageException(
        message: 'Failed to save image to file: $path',
        originalError: e,
      );
    }
  }
}
