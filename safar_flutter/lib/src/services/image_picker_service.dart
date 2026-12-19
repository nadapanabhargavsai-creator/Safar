import 'image_picker_service_stub.dart'
    if (dart.library.js_interop) 'image_picker_service_web.dart'
    as impl;

/// Picks a profile photo from the user's device and returns a compact
/// square JPEG data URL (`data:image/jpeg;base64,...`), or `null` if cancelled
/// or unsupported on the current platform.
Future<String?> pickSafarProfileImageDataUrl() =>
    impl.pickProfileImageDataUrlImpl();
