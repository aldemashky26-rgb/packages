import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:utils/image/image_exception.dart';
import 'package:utils/image/image_service.dart';

void main() {
  group('FlutterImageProcessor', () {
    late FlutterImageProcessor processor;
    late Uint8List testPngImage;
    late Uint8List testJpegImage;
    const testImageWidth = 200;
    const testImageHeight = 150;

    setUp(() {
      processor = FlutterImageProcessor();

      // Create a test PNG image
      final pngImage = img.Image(
        width: testImageWidth,
        height: testImageHeight,
      );
      // Fill with a gradient pattern for testing
      for (var y = 0; y < testImageHeight; y++) {
        for (var x = 0; x < testImageWidth; x++) {
          final r = (x * 255 / testImageWidth).toInt();
          final g = (y * 255 / testImageHeight).toInt();
          final b = 128;
          pngImage.setPixel(x, y, img.ColorRgb8(r, g, b));
        }
      }
      testPngImage = Uint8List.fromList(img.encodePng(pngImage));

      // Create a test JPEG image
      final jpegImage = img.Image(
        width: testImageWidth,
        height: testImageHeight,
      );
      for (var y = 0; y < testImageHeight; y++) {
        for (var x = 0; x < testImageWidth; x++) {
          final r = (x * 255 / testImageWidth).toInt();
          final g = (y * 255 / testImageHeight).toInt();
          final b = 128;
          jpegImage.setPixel(x, y, img.ColorRgb8(r, g, b));
        }
      }
      testJpegImage = Uint8List.fromList(img.encodeJpg(jpegImage, quality: 90));
    });

    group('compress', () {
      // Note: flutter_image_compress requires platform channels and may not work
      // in unit tests. These tests verify the method signature and error handling.
      test('should throw ImageException for empty image', () async {
        expect(
          () => processor.compress(Uint8List(0)),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for invalid quality (< 0)', () async {
        expect(
          () => processor.compress(testPngImage, quality: -1),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for invalid quality (> 100)', () async {
        expect(
          () => processor.compress(testPngImage, quality: 101),
          throwsA(isA<ImageException>()),
        );
      });

      // These tests may fail in unit test environment due to platform channel requirements
      // They should pass when running on a device/emulator
      test('should compress PNG image successfully', () async {
        try {
          final result = await processor.compress(testPngImage);
          expect(result, isNotEmpty);
          // In unit tests, flutter_image_compress may not work, so we just check
          // that it doesn't throw (unless it's a platform error)
        } on ImageException catch (e) {
          // If it's a platform/unimplemented error, that's expected in unit tests
          if (e.originalError is UnimplementedError) {
            // Skip this test in unit test environment
            return;
          }
          rethrow;
        }
      }, skip: false);

      test('should compress JPEG image successfully', () async {
        try {
          final result = await processor.compress(testJpegImage);
          expect(result, isNotEmpty);
        } on ImageException catch (e) {
          if (e.originalError is UnimplementedError) {
            // Skip this test in unit test environment
            return;
          }
          rethrow;
        }
      }, skip: false);

      test('should compress with custom quality', () async {
        try {
          final result = await processor.compress(testPngImage, quality: 50);
          expect(result, isNotEmpty);
        } on ImageException catch (e) {
          if (e.originalError is UnimplementedError) {
            return;
          }
          rethrow;
        }
      }, skip: false);

      test('should use default quality when not provided', () async {
        try {
          final result = await processor.compress(testPngImage);
          expect(result, isNotEmpty);
        } on ImageException catch (e) {
          if (e.originalError is UnimplementedError) {
            return;
          }
          rethrow;
        }
      }, skip: false);

      test('should accept quality at boundaries', () async {
        try {
          final result0 = await processor.compress(testPngImage, quality: 0);
          expect(result0, isNotEmpty);

          final result100 = await processor.compress(
            testPngImage,
            quality: 100,
          );
          expect(result100, isNotEmpty);
        } on ImageException catch (e) {
          if (e.originalError is UnimplementedError) {
            return;
          }
          rethrow;
        }
      }, skip: false);
    });

    group('resize', () {
      test('should resize image to specified dimensions', () async {
        const newWidth = 100;
        const newHeight = 75;
        final result = await processor.resize(
          testPngImage,
          width: newWidth,
          height: newHeight,
        );

        expect(result, isNotEmpty);
        final decoded = img.decodeImage(result);
        expect(decoded, isNotNull);
        expect(decoded!.width, newWidth);
        expect(decoded.height, newHeight);
      });

      test('should resize only width when height is null', () async {
        const newWidth = 100;
        final result = await processor.resize(testPngImage, width: newWidth);

        expect(result, isNotEmpty);
        final decoded = img.decodeImage(result);
        expect(decoded, isNotNull);
        expect(decoded!.width, newWidth);
        // Height should maintain aspect ratio or be original
        expect(decoded.height, greaterThan(0));
      });

      test('should resize only height when width is null', () async {
        const newHeight = 75;
        final result = await processor.resize(testPngImage, height: newHeight);

        expect(result, isNotEmpty);
        final decoded = img.decodeImage(result);
        expect(decoded, isNotNull);
        expect(decoded!.height, newHeight);
        // Width should maintain aspect ratio or be original
        expect(decoded.width, greaterThan(0));
      });

      test('should return original when dimensions unchanged', () async {
        final result = await processor.resize(
          testPngImage,
          width: testImageWidth,
          height: testImageHeight,
        );

        expect(result, equals(testPngImage));
      });

      test('should preserve PNG format after resize', () async {
        final result = await processor.resize(
          testPngImage,
          width: 100,
          height: 75,
        );

        // Check PNG signature
        expect(result[0], 0x89);
        expect(result[1], 0x50);
        expect(result[2], 0x4E);
        expect(result[3], 0x47);
      });

      test('should preserve JPEG format after resize', () async {
        final result = await processor.resize(
          testJpegImage,
          width: 100,
          height: 75,
        );

        // Check JPEG signature
        expect(result[0], 0xFF);
        expect(result[1], 0xD8);
      });

      test('should throw ImageException for empty image', () async {
        expect(
          () => processor.resize(Uint8List(0), width: 100, height: 100),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for invalid width', () async {
        expect(
          () => processor.resize(testPngImage, width: 0),
          throwsA(isA<ImageException>()),
        );

        expect(
          () => processor.resize(testPngImage, width: -10),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for invalid height', () async {
        expect(
          () => processor.resize(testPngImage, height: 0),
          throwsA(isA<ImageException>()),
        );

        expect(
          () => processor.resize(testPngImage, height: -10),
          throwsA(isA<ImageException>()),
        );
      });
    });

    group('crop', () {
      test('should crop image successfully', () async {
        const cropLeft = 50;
        const cropTop = 25;
        const cropWidth = 100;
        const cropHeight = 75;
        final cropRegion = Rect.fromLTWH(
          cropLeft.toDouble(),
          cropTop.toDouble(),
          cropWidth.toDouble(),
          cropHeight.toDouble(),
        );

        final result = await processor.crop(testPngImage, cropRegion);

        expect(result, isNotEmpty);
        final decoded = img.decodeImage(result);
        expect(decoded, isNotNull);
        expect(decoded!.width, cropWidth);
        expect(decoded.height, cropHeight);
      });

      test('should crop from top-left corner', () async {
        const cropWidth = 50;
        const cropHeight = 50;
        final cropRegion = Rect.fromLTWH(
          0,
          0,
          cropWidth.toDouble(),
          cropHeight.toDouble(),
        );

        final result = await processor.crop(testPngImage, cropRegion);

        expect(result, isNotEmpty);
        final decoded = img.decodeImage(result);
        expect(decoded, isNotNull);
        expect(decoded!.width, cropWidth);
        expect(decoded.height, cropHeight);
      });

      test('should preserve PNG format after crop', () async {
        final cropRegion = Rect.fromLTWH(10, 10, 50, 50);
        final result = await processor.crop(testPngImage, cropRegion);

        // Check PNG signature
        expect(result[0], 0x89);
        expect(result[1], 0x50);
        expect(result[2], 0x4E);
        expect(result[3], 0x47);
      });

      test('should preserve JPEG format after crop', () async {
        final cropRegion = Rect.fromLTWH(10, 10, 50, 50);
        final result = await processor.crop(testJpegImage, cropRegion);

        // Check JPEG signature
        expect(result[0], 0xFF);
        expect(result[1], 0xD8);
      });

      test('should throw ImageException for empty image', () async {
        final cropRegion = Rect.fromLTWH(0, 0, 10, 10);
        expect(
          () => processor.crop(Uint8List(0), cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for zero width', () async {
        final cropRegion = Rect.fromLTWH(0, 0, 0, 10);
        expect(
          () => processor.crop(testPngImage, cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for zero height', () async {
        final cropRegion = Rect.fromLTWH(0, 0, 10, 0);
        expect(
          () => processor.crop(testPngImage, cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for negative width', () async {
        final cropRegion = Rect.fromLTWH(0, 0, -10, 10);
        expect(
          () => processor.crop(testPngImage, cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for negative height', () async {
        final cropRegion = Rect.fromLTWH(0, 0, 10, -10);
        expect(
          () => processor.crop(testPngImage, cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for out of bounds (left)', () async {
        final cropRegion = Rect.fromLTWH(-10, 0, 50, 50);
        expect(
          () => processor.crop(testPngImage, cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for out of bounds (top)', () async {
        final cropRegion = Rect.fromLTWH(0, -10, 50, 50);
        expect(
          () => processor.crop(testPngImage, cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for out of bounds (right)', () async {
        final cropRegion = Rect.fromLTWH(
          testImageWidth - 50,
          0,
          100, // Extends beyond image width
          50,
        );
        expect(
          () => processor.crop(testPngImage, cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for out of bounds (bottom)', () async {
        final cropRegion = Rect.fromLTWH(
          0,
          testImageHeight - 50,
          50,
          100, // Extends beyond image height
        );
        expect(
          () => processor.crop(testPngImage, cropRegion),
          throwsA(isA<ImageException>()),
        );
      });

      test('should handle crop at image boundaries', () async {
        final cropRegion = Rect.fromLTWH(
          0,
          0,
          testImageWidth.toDouble(),
          testImageHeight.toDouble(),
        );
        final result = await processor.crop(testPngImage, cropRegion);
        expect(result, isNotEmpty);
      });
    });

    group('saveToFile', () {
      late Directory tempDir;

      setUp(() {
        tempDir = Directory.systemTemp.createTempSync('image_test_');
      });

      tearDown(() {
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      });

      test('should save image to file successfully', () async {
        final filePath = '${tempDir.path}/test_image.png';
        final result = await processor.saveToFile(testPngImage, filePath);

        expect(result, filePath);
        final file = File(filePath);
        expect(file.existsSync(), isTrue);
        expect(file.readAsBytesSync(), equals(testPngImage));
      });

      test('should create directory if it does not exist', () async {
        final filePath = '${tempDir.path}/subdir/test_image.png';
        final result = await processor.saveToFile(testPngImage, filePath);

        expect(result, filePath);
        final file = File(filePath);
        expect(file.existsSync(), isTrue);
        expect(file.parent.existsSync(), isTrue);
      });

      test('should save JPEG image to file', () async {
        final filePath = '${tempDir.path}/test_image.jpg';
        final result = await processor.saveToFile(testJpegImage, filePath);

        expect(result, filePath);
        final file = File(filePath);
        expect(file.existsSync(), isTrue);
        expect(file.readAsBytesSync(), equals(testJpegImage));
      });

      test('should throw ImageException for empty image', () async {
        final filePath = '${tempDir.path}/empty.png';
        expect(
          () => processor.saveToFile(Uint8List(0), filePath),
          throwsA(isA<ImageException>()),
        );
      });

      test('should throw ImageException for empty path', () async {
        expect(
          () => processor.saveToFile(testPngImage, ''),
          throwsA(isA<ImageException>()),
        );
      });
    });

    group('ImageException', () {
      test('should create exception with message', () {
        final exception = ImageException(message: 'Test error');
        expect(exception.message, 'Test error');
        expect(exception.originalError, isNull);
      });

      test('should create exception with message and original error', () {
        final originalError = Exception('Original');
        final exception = ImageException(
          message: 'Test error',
          originalError: originalError,
        );
        expect(exception.message, 'Test error');
        expect(exception.originalError, originalError);
      });

      test('should format toString correctly without original error', () {
        final exception = ImageException(message: 'Test error');
        expect(exception.toString(), 'ImageException: Test error');
      });

      test('should format toString correctly with original error', () {
        final originalError = Exception('Original');
        final exception = ImageException(
          message: 'Test error',
          originalError: originalError,
        );
        final toString = exception.toString();
        expect(toString, contains('ImageException: Test error'));
        expect(toString, contains('Original error:'));
      });
    });

    group('integration tests', () {
      test('should resize and crop in sequence', () async {
        // Resize
        final resized = await processor.resize(
          testPngImage,
          width: 100,
          height: 75,
        );
        expect(resized, isNotEmpty);

        // Crop
        final cropRegion = Rect.fromLTWH(10, 10, 50, 50);
        final cropped = await processor.crop(resized, cropRegion);
        expect(cropped, isNotEmpty);

        // Verify final image
        final decoded = img.decodeImage(cropped);
        expect(decoded, isNotNull);
        expect(decoded!.width, 50);
        expect(decoded.height, 50);
      });

      test('should compress, resize, and crop in sequence', () async {
        // Compress (may fail in unit tests due to platform channels)
        Uint8List compressed;
        try {
          compressed = await processor.compress(testPngImage, quality: 70);
          expect(compressed, isNotEmpty);
        } on ImageException catch (e) {
          if (e.originalError is UnimplementedError) {
            // Skip compression in unit test environment, use original image
            compressed = testPngImage;
          } else {
            rethrow;
          }
        }

        // Resize
        final resized = await processor.resize(
          compressed,
          width: 100,
          height: 75,
        );
        expect(resized, isNotEmpty);

        // Crop
        final cropRegion = Rect.fromLTWH(10, 10, 50, 50);
        final cropped = await processor.crop(resized, cropRegion);
        expect(cropped, isNotEmpty);

        // Verify final image
        final decoded = img.decodeImage(cropped);
        expect(decoded, isNotNull);
        expect(decoded!.width, 50);
        expect(decoded.height, 50);
      });

      test('should handle large images', () async {
        // Create a larger test image
        final largeImage = img.Image(width: 1000, height: 800);
        for (var y = 0; y < 800; y++) {
          for (var x = 0; x < 1000; x++) {
            largeImage.setPixel(x, y, img.ColorRgb8(128, 128, 128));
          }
        }
        final largeImageBytes = Uint8List.fromList(img.encodePng(largeImage));

        final resized = await processor.resize(
          largeImageBytes,
          width: 500,
          height: 400,
        );
        expect(resized, isNotEmpty);

        final decoded = img.decodeImage(resized);
        expect(decoded, isNotNull);
        expect(decoded!.width, 500);
        expect(decoded.height, 400);
      });
    });
  });
}
