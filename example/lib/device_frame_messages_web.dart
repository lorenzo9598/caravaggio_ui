import 'dart:js_interop';

/// Parent → iframe. `1` draws the phone, `0` removes it.
const _frameOnMessage = 'caravaggio-demo-frame:1';
const _frameOffMessage = 'caravaggio-demo-frame:0';

/// Iframe → parent, sent once the listener is attached.
const _readyMessage = 'caravaggio-demo-ready';

@JS('window')
external _DemoWindow get _demoWindow;

@JS('Object.is')
external bool _sameObject(JSAny? a, JSAny? b);

@JS()
extension type _DemoWindow(JSObject _) implements JSObject {
  external _DemoWindow get parent;
  external _DemoLocation get location;
  external void addEventListener(JSString type, JSFunction listener);
  external void postMessage(JSAny? message, JSString targetOrigin);
}

@JS()
extension type _DemoLocation(JSObject _) implements JSObject {
  external String get origin;
}

@JS()
extension type _DemoMessageEvent(JSObject _) implements JSObject {
  external String get origin;
  external JSAny? get data;
}

/// Same-origin updates from the demo page (`caravaggio-demo-frame:0|1`).
///
/// Also tells the parent the example is listening, so a toggle that happened
/// while Flutter was still booting is applied without reloading the iframe.
void listenForDeviceFrameMessages(void Function(bool showFrame) onFrame) {
  final origin = _demoWindow.location.origin;
  _demoWindow.addEventListener(
    'message'.toJS,
    ((JSObject event) {
      final message = _DemoMessageEvent(event);
      if (message.origin != origin) {
        return;
      }
      final data = message.data;
      if (data == null || !data.isA<JSString>()) {
        return;
      }
      switch ((data as JSString).toDart) {
        case _frameOnMessage:
          onFrame(true);
        case _frameOffMessage:
          onFrame(false);
      }
    }).toJS,
  );

  final parent = _demoWindow.parent;
  if (!_sameObject(parent, _demoWindow)) {
    parent.postMessage(_readyMessage.toJS, origin.toJS);
  }
}
