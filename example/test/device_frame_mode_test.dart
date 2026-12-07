import 'package:caravaggio_ui_app/device_frame_mode.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('hides the device frame when the binary is not a live-demo preview', () {
    expect(
      shouldShowDeviceFrame(previewMode: false, frameQuery: null),
      isFalse,
    );
    expect(
      shouldShowDeviceFrame(previewMode: false, frameQuery: '1'),
      isFalse,
    );
    expect(
      shouldShowDeviceFrame(previewMode: false, frameQuery: '0'),
      isFalse,
    );
  });

  test('shows the device frame when preview is on and frame is absent', () {
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: null),
      isTrue,
    );
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: ''),
      isTrue,
    );
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: '   '),
      isTrue,
    );
  });

  test('reads frame=0 and frame=1', () {
    expect(shouldShowDeviceFrame(previewMode: true, frameQuery: '1'), isTrue);
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: 'true'),
      isTrue,
    );
    expect(shouldShowDeviceFrame(previewMode: true, frameQuery: 'on'), isTrue);
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: 'yes'),
      isTrue,
    );
    expect(shouldShowDeviceFrame(previewMode: true, frameQuery: '0'), isFalse);
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: 'false'),
      isFalse,
    );
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: 'off'),
      isFalse,
    );
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: 'OFF'),
      isFalse,
    );
    expect(shouldShowDeviceFrame(previewMode: true, frameQuery: 'no'), isFalse);
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: ' 0 '),
      isFalse,
    );
  });

  test('keeps the frame on for an unknown frame query', () {
    expect(
      shouldShowDeviceFrame(previewMode: true, frameQuery: 'maybe'),
      isTrue,
    );
  });
}
