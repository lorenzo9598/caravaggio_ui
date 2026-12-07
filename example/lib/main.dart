import 'package:caravaggio_ui/caravaggio_ui.dart';
import 'package:caravaggio_ui_app/device_frame_messages.dart';
import 'package:caravaggio_ui_app/device_frame_mode.dart';
import 'package:caravaggio_ui_app/main_app.dart';
import 'package:caravaggio_ui_app/preview_scroll_behavior.dart';
import 'package:caravaggio_ui_app/webview_device_info.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

/// Live-demo phone chrome. Off for a normal `flutter run`, for `?frame=0`,
/// and after the demo page asks for FullScreen.
final ValueNotifier<bool> _deviceFrameVisible = ValueNotifier<bool>(false);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize date formatting
  await initializeDateFormatting('en', null);

  CaravaggioUI.initialize(
    primaryColor: const Color(0xFF6F513B),
    secondaryColor: const Color(0xFF405055),
    // primaryColor: Colors.blue,
    // secondaryColor: Colors.yellow,
    // primaryColor: const Color(0xFF662D8C),
    // secondaryColor: const Color(0xFFED1E79),
  );

  _deviceFrameVisible.value = shouldShowDeviceFrame(
    previewMode: isPreviewMode,
    frameQuery: Uri.base.queryParameters['frame'],
  );

  if (isPreviewMode) {
    listenForDeviceFrameMessages((showFrame) {
      _deviceFrameVisible.value = showFrame;
    });
  }

  runApp(const PreviewHost());
}

/// Switches the DevicePreview wrapper without recreating [MainApp] state.
class PreviewHost extends StatefulWidget {
  const PreviewHost({super.key});

  @override
  State<PreviewHost> createState() => _PreviewHostState();
}

class _PreviewHostState extends State<PreviewHost> {
  final GlobalKey _appKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _deviceFrameVisible.addListener(_onFrameChanged);
  }

  @override
  void dispose() {
    _deviceFrameVisible.removeListener(_onFrameChanged);
    super.dispose();
  }

  void _onFrameChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (!_deviceFrameVisible.value) {
      return MainApp(key: _appKey);
    }
    return DevicePreview(
      builder: (context) => MainApp(key: _appKey),
      backgroundColor: Colors.white,
      defaultDevice: webviewDeviceInfo,
      isToolbarVisible: false,
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  void initState() {
    super.initState();
    CaravaggioUI.instance.colorsListenable.addListener(_onColorsChanged);
  }

  @override
  void dispose() {
    CaravaggioUI.instance.colorsListenable.removeListener(_onColorsChanged);
    super.dispose();
  }

  void _onColorsChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final showFrame = _deviceFrameVisible.value;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: showFrame ? DevicePreview.locale(context) : null,
      title: 'Caravaggio UI',
      theme: CUI.themeData,
      scrollBehavior: showFrame
          ? const PreviewScrollBehavior()
          : const MaterialScrollBehavior(),
      builder: (context, child) {
        final content = child ?? const SizedBox.shrink();
        if (!showFrame) {
          return CToast(child: content);
        }
        return AbsorbWheelScroll(
          child: CToast(
            child: DevicePreview.appBuilder(context, content),
          ),
        );
      },
      home: const HomeScreen(),
    );
  }
}
