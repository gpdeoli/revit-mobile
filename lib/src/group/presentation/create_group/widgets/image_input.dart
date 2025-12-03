import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImageInput extends StatelessWidget {
  const ImageInput({
    super.key,
    required this.onTap,
    this.image,
    required this.label,
  });

  final String label;
  final VoidCallback onTap;
  final File? image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: image == null
            ? Center(child: Text(label))
            : ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.file(
                  image!,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
      ),
    );
  }
}
