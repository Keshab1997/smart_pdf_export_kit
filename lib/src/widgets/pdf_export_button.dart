import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../models/pdf_strings.dart';

/// Material 3 button that generates PDF bytes asynchronously, manages its own
/// loading spinner, and hands the resulting `(bytes, fileName)` to [onExported].
class PdfExportButton extends StatefulWidget {
  const PdfExportButton({
    super.key,
    required this.fileName,
    required this.buildPdfBytes,
    required this.onExported,
    this.strings = const PdfStrings.en(),
  });

  final String fileName;
  final Future<Uint8List> Function() buildPdfBytes;
  final Future<void> Function(Uint8List bytes, String fileName) onExported;
  final PdfStrings strings;

  @override
  State<PdfExportButton> createState() => _PdfExportButtonState();
}

class _PdfExportButtonState extends State<PdfExportButton> {
  bool _busy = false;

  Future<void> _handlePress() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final bytes = await widget.buildPdfBytes();
      await widget.onExported(bytes, widget.fileName);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(widget.strings.exportedSnackBar)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${widget.strings.exportErrorPrefix}$e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: _busy ? null : _handlePress,
      icon: _busy
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.picture_as_pdf_rounded, size: 18),
      label: Text(
        _busy
            ? widget.strings.exportingLabel
            : widget.strings.exportButtonLabel,
      ),
    );
  }
}
