import 'dart:ui' as ui;
import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> saveIconAsPng() async {
  // Create a picture recorder
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);

  // Set size (1024x1024 recommended for app icons)
  const size = Size(1024, 1024);

  // Draw background color (purple in this example)
  final backgroundPaint = Paint()..color = const Color(0xFF8B289B); // Purple color
  canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), backgroundPaint);


  // Draw icon
  final icon = Icons.sentiment_very_satisfied;
  final builder = ParagraphBuilder(ParagraphStyle())
    ..pushStyle(ui.TextStyle(
      color: Colors.white,
      fontSize: 800, // Large size for high quality
      fontFamily: 'MaterialIcons',
    ))
    ..addText(String.fromCharCode(icon.codePoint));

  final paragraph = builder.build();
  paragraph.layout(const ParagraphConstraints(width: 1024));

  // Center the icon
  canvas.drawParagraph(
    paragraph,
    Offset((size.width - paragraph.width) + 100,
        (size.height - paragraph.height) / 2),
  );

  // Convert to image
  final picture = recorder.endRecording();
  final image = await picture.toImage(size.width.toInt(), size.height.toInt());
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  final buffer = byteData!.buffer.asUint8List();

  // Save to file
  final file = File('${Directory.current.path}/assets/icon/icon.png');
  await file.create(recursive: true);  // Creates folders if they don't exist
  await file.writeAsBytes(buffer);
}

void main() async {
  await saveIconAsPng();
}