# example

Short snippet for the pub.dev Example tab. The full component gallery stays in `example/lib` and is not copied here.

Live demo: [caravaggioui.com/demo](https://caravaggioui.com/demo/)

## Minimal app

Call `CaravaggioUI.initialize` before `runApp`. Pass `CUI.themeData` to `MaterialApp` and wrap the child with `CToast` so messages can be shown from any route.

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
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CScaffold(
      showBackButton: false,
      title: CText.title('Caravaggio UI'),
      bodyBuilder: (context, topPadding) {
        return Padding(
          padding: EdgeInsets.only(top: topPadding),
          child: Center(
            child: CButton.elevated(
              onPressed: () {
                CToast.of(context).showMessage(
                  title: 'Hello from Caravaggio UI',
                  variant: CToastVariant.success,
                );
              },
              child: CText.label('Show a toast'),
            ),
          ),
        );
      },
    );
  }
}
```

`showBackButton` is false because this page is the root and has no route to pop. Light and dark color variants are optional and omitted here.

`example/lib` remains the full gallery. This README is only the snippet pub.dev shows.
