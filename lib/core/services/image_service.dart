import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Resim oluşturma servisi - kullanıcı baş harfleri ile profil resmi oluşturur
class ImageService {
  /// Kullanıcı adı ve soyadından baş harflerle resim oluştur
  Future<Uint8List?> generateImage(
    String name,
    String surname,
    int gender,
  ) async {
    if (name.isEmpty || surname.isEmpty) {
      return null;
    }

    final initials = '${name[0]}${surname[0]}'.toUpperCase();
    const size = 200.0;

    // Canvas oluştur
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);

    // Arka plan rengi (cinsiyet bazlı)
    final backgroundColor = gender == 2
        ? const Color(0xFFFFC0CB) // Kadın için pembe
        : const Color(0xFF2196F3); // Erkek için mavi

    // Arka plan çiz
    final backgroundPaint = Paint()..color = backgroundColor;
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size, size),
      backgroundPaint,
    );

    // Metin stil
    final textStyle = ui.TextStyle(
      color: Colors.white,
      fontSize: 60,
      fontWeight: FontWeight.bold,
    );

    final paragraphStyle = ui.ParagraphStyle(
      textAlign: TextAlign.center,
    );

    final paragraphBuilder = ui.ParagraphBuilder(paragraphStyle)
      ..pushStyle(textStyle)
      ..addText(initials);

    final paragraph = paragraphBuilder.build()
      ..layout(ui.ParagraphConstraints(width: size));

    // Metni ortala ve çiz
    final xOffset = (size - paragraph.width) / 2;
    final yOffset = (size - paragraph.height) / 2;
    canvas.drawParagraph(paragraph, Offset(xOffset, yOffset));

    // Image'a dönüştür
    final picture = recorder.endRecording();
    final image = await picture.toImage(size.toInt(), size.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    return byteData?.buffer.asUint8List();
  }

  /// Alternatif resim oluşturma methodu
  Future<Uint8List?> generateImageP(
    String name,
    String surname,
    int gender,
  ) async {
    return generateImage(name, surname, gender);
  }

  /// Baş harfleri widget olarak döndür (daha basit kullanım için)
  Widget buildInitialsAvatar({
    required String name,
    required String surname,
    required int gender,
    double size = 50.0,
  }) {
    if (name.isEmpty || surname.isEmpty) {
      return Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: Colors.grey,
          shape: BoxShape.circle,
        ),
      );
    }

    final initials = '${name[0]}${surname[0]}'.toUpperCase();
    final backgroundColor =
        gender == 2 ? const Color(0xFFFFC0CB) : const Color(0xFF2196F3);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: Colors.white,
            fontSize: size * 0.4,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
