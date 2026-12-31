// Internal. What an image may be loaded from, and how much of it.

const int kMaxImageBytes = 10 * 1024 * 1024;
const Duration kImageLoadTimeout = Duration(seconds: 15);

/// A refused or failed image load. [reason] holds no part of the address.
class ImageLoadFailure implements Exception {
  const ImageLoadFailure(this.reason);

  static const unsupportedAddress = 'unsupported_address';
  static const timeout = 'timeout';
  static const tooLarge = 'too_large';
  static const httpStatus = 'http_status';
  static const redirect = 'redirect';
  static const network = 'network';
  static const invalidImage = 'invalid_image';

  final String reason;

  @override
  String toString() => 'Image load failed: $reason';
}

bool isWebAddress(Uri url) =>
    (url.scheme == 'http' || url.scheme == 'https') && url.host.isNotEmpty;

/// [address] as an http or https URL, else null. An address needs a host and
/// no leading white space; `//host/path` takes its scheme from [base], which is
/// a web address only on the web.
Uri? imageUri(String address, {Uri? base}) {
  if (address != address.trimLeft()) return null;
  final parsed = Uri.tryParse(address);
  if (parsed == null || parsed.host.isEmpty) return null;
  final Uri url;
  try {
    url = (base ?? Uri.base).resolveUri(parsed);
  } on FormatException {
    return null;
  }
  return isWebAddress(url) ? url : null;
}
