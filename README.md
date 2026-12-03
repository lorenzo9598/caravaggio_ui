# CaravaggioUI

<div align="center">
    <img src="https://raw.githubusercontent.com/lorenzo9598/caravaggio_ui/refs/heads/main/assets-for-api-docs/logo.png" alt="Caravaggio UI logo" width="300">
</div>

Caravaggio UI is a Flutter package of themed widgets, set up once from a primary and a secondary color.

[Website](https://caravaggioui.com) · [Live demo](https://caravaggioui.com/demo/)

The component list is on the website and in the live demo.

## Fast start

```sh
flutter pub add caravaggio_ui
```

`HomeScreen` is a widget you write in your app.

```dart
import 'package:caravaggio_ui/caravaggio_ui.dart';
import 'package:flutter/material.dart';

void main() {
  CaravaggioUI.initialize(
    primaryColor: const Color(0xFF662D8C),
    secondaryColor: const Color(0xFFED1E79),
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Caravaggio UI',
      theme: CUI.themeData,
      builder: (context, child) => CToast(child: child ?? const SizedBox.shrink()),
      home: const HomeScreen(),
    );
  }
}
```
