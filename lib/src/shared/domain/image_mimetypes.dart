enum ImageMimetypes { jpeg, png, webp }

extension ImageMimetypesExtension on ImageMimetypes {
  String get mimeType {
    switch (this) {
      case ImageMimetypes.jpeg:
        return 'image/jpeg';
      case ImageMimetypes.png:
        return 'image/png';
      case ImageMimetypes.webp:
        return 'image/webp';
    }
  }
}

ImageMimetypes? fromMime(String? mime) {
  if (mime == null) return null;

  switch (mime.toLowerCase()) {
    case "image/jpeg":
    case "image/jpg":
      return ImageMimetypes.jpeg;

    case "image/png":
      return ImageMimetypes.png;

    case "image/webp":
      return ImageMimetypes.webp;
  }

  return null;
}
