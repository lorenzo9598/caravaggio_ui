/// Whether the website live demo should draw the DevicePreview phone frame.
///
/// [previewMode] is the `--dart-define=preview=true` build flag.
/// [frameQuery] is the `frame` query parameter (`0` hides the frame, `1` shows
/// it). When the parameter is absent and [previewMode] is true, the frame stays
/// on so a desktop build or a direct open of the example still shows the phone.
bool shouldShowDeviceFrame({
  required bool previewMode,
  String? frameQuery,
}) {
  if (!previewMode) {
    return false;
  }
  final normalized = frameQuery?.trim().toLowerCase();
  if (normalized == null || normalized.isEmpty) {
    return true;
  }
  switch (normalized) {
    case '0':
    case 'false':
    case 'off':
    case 'no':
      return false;
    default:
      return true;
  }
}
