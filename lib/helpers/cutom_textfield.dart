import 'package:constructive_pathology/helpers/size_config.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final bool obscureText;
  final int maxLines;
  final bool isSearch;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final VoidCallback? onTap;
  final bool isError;
  final FocusNode? focusNode;
  const CustomTextField({
    super.key,
    required this.hint,
    required this.controller,
    this.obscureText = false,
    this.maxLines = 1,
    this.isSearch = false,
    this.onChanged,
    this.onEditingComplete,
    this.onTap, // ✅
    this.isError = false,
    this.focusNode,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller;
    _controller.addListener(_update);
  }

  void _update() => setState(() {});

  @override
  void dispose() {
    _controller.removeListener(_update);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 0),
      child: TextField(
        controller: _controller,
        obscureText: widget.obscureText,
        maxLines: widget.maxLines,
        onChanged: widget.onChanged,
        focusNode: widget.focusNode,
        onEditingComplete: widget.onEditingComplete,
        style: GoogleFonts.literata(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: GoogleFonts.literata(
            color: Colors.white38,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
          filled: true,
          fillColor: const Color(0xFF2A2A2A),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none, // No border
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          suffixIcon:
              widget.isSearch
                  ? GestureDetector(
                    onTap: widget.onTap,
                    child: Padding(
                      padding: EdgeInsets.only(right: wi(20)),
                      child: Image.asset(
                        _controller.text.isEmpty
                            ? 'assets/search.png'
                            : 'assets/delete.png',
                        width: wi(24),
                        height: wi(24),
                      ),
                    ),
                  )
                  : null,
          suffixIconConstraints: const BoxConstraints(
            maxHeight: 44,
            maxWidth: 44,
            minHeight: 44,
            minWidth: 44,
          ),
        ),
      ),
    );
  }
}
