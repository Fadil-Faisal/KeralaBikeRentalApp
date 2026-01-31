// lib/widgets/document_scanner_card.dart
import 'dart:typed_data';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DocumentScannerCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool isUploaded;
  final bool isScanning;
  final dynamic image; // Can accept File or null
  final Uint8List? imageBytes;
  final VoidCallback onCapture;
  final VoidCallback onGallery;
  final VoidCallback onRetake;
  final Animation<double> scanAnimation;
  final VoidCallback onTap;

  const DocumentScannerCard({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.isUploaded,
    required this.isScanning,
    this.image,
    this.imageBytes,
    required this.onCapture,
    required this.onGallery,
    required this.onRetake,
    required this.scanAnimation,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget displayImage() {
      if (imageBytes != null) {
        return Image.memory(imageBytes!, fit: BoxFit.cover);
      } else if (image != null && image is File) {
        return Image.file(image, fit: BoxFit.cover);
      } else {
        return Icon(icon, size: 60, color: color);
      }
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: isScanning ? null : onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              SizedBox(
                width: 100,
                height: 70,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      displayImage(),
                      if (isScanning)
                        FadeTransition(
                          opacity: scanAnimation,
                          child: Container(
                            color: Colors.black45,
                            child: Center(
                              child: CircularProgressIndicator(color: Colors.white),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                    Text(subtitle, style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
                    const SizedBox(height: 8),
                    if (isUploaded)
                      Text('Uploaded', style: GoogleFonts.poppins(color: Colors.green, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Column(
                children: [
                  IconButton(icon: const Icon(Icons.camera_alt), color: color, onPressed: isScanning ? null : onCapture),
                  IconButton(icon: const Icon(Icons.photo_library), color: color, onPressed: isScanning ? null : onGallery),
                  if (isUploaded)
                    IconButton(icon: const Icon(Icons.refresh), color: color, onPressed: isScanning ? null : onRetake),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
