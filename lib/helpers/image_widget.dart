import 'dart:io';
import 'package:flutter/material.dart';
import 'package:constructive_pathology/helpers/image_picker_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ---- helpers --------------------------------------------------------------

Future<File?> _getSavedFile({
  required String prefsKey,
  String ext = 'jpg',
}) async {
  final sp = await SharedPreferences.getInstance();
  final name = sp.getString(prefsKey);
  if (name == null || name.isEmpty) return null;

  // keep using temp dir to match your ImageService
  final dir = await getTemporaryDirectory();
  final f = File('${dir.path}/$name.$ext');
  return f.existsSync() ? f : null;
}

Future<void> _saveName({required String prefsKey, required String name}) async {
  final sp = await SharedPreferences.getInstance();
  await sp.setString(prefsKey, name);
}

/// ---- VIEW widget (read-only) ---------------------------------------------

class SavedImageView extends StatelessWidget {
  /// Unique key for this image slot in SharedPreferences
  final String prefsKey;

  /// Square size in logical pixels
  final double size;

  /// Border radius (use a big value like 999 for circle)
  final double borderRadius;

  final Color bgColor;
  final IconData placeholderIcon;

  const SavedImageView({
    super.key,
    required this.prefsKey,
    this.size = 56,
    this.borderRadius = 999,
    this.bgColor = const Color(0xFF2A2A2A),
    this.placeholderIcon = Icons.person,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<File?>(
      future: _getSavedFile(prefsKey: prefsKey),
      builder: (context, snap) {
        final file = snap.data;
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          clipBehavior: Clip.antiAlias,
          child:
              file == null
                  ? Center(
                    child: Icon(
                      placeholderIcon,
                      color: Colors.white54,
                      size: size * 0.5,
                    ),
                  )
                  : Image.file(file, fit: BoxFit.cover),
        );
      },
    );
  }
}

/// ---- PICKER widget (tap to choose & save) --------------------------------

class SavedImagePicker extends StatefulWidget {
  /// Unique key for this image slot in SharedPreferences
  final String prefsKey;

  /// Square size in logical pixels
  final double size;

  /// Border radius (use a big value like 999 for circle)
  final double borderRadius;

  final Color bgColor;
  final IconData addIcon;

  /// Optional: called when a new image was saved (returns base name)
  final ValueChanged<String>? onSaved;

  const SavedImagePicker({
    super.key,
    required this.prefsKey,
    this.size = 160,
    this.borderRadius = 999,
    this.bgColor = const Color(0xFF2A2A2A),
    this.addIcon = Icons.add,
    this.onSaved,
  });

  @override
  State<SavedImagePicker> createState() => _SavedImagePickerState();
}

class _SavedImagePickerState extends State<SavedImagePicker> {
  int _version = 0; // bump to refresh FutureBuilder after save

  Future<void> _pick() async {
    // Your service should copy to temp and return the base name (without .jpg)
    final imageName = await ImageService.pickAndSaveImage();
    if (imageName == null || !mounted) return;

    await _saveName(prefsKey: widget.prefsKey, name: imageName);
    widget.onSaved?.call(imageName);

    if (mounted) setState(() => _version++);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _pick,
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: FutureBuilder<File?>(
        key: ValueKey('${widget.prefsKey}#$_version'),
        future: _getSavedFile(prefsKey: widget.prefsKey),
        builder: (context, snap) {
          final file = snap.data;
          return Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: widget.bgColor,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(color: Color(0xfff5f6f7).withOpacity(.24)),
            ),
            clipBehavior: Clip.antiAlias,
            child:
                file == null
                    ? Center(
                      child: Icon(
                        widget.addIcon,
                        color: Colors.white54,
                        size: widget.size * 0.45,
                      ),
                    )
                    : Image.file(file, fit: BoxFit.cover),
          );
        },
      ),
    );
  }
}
