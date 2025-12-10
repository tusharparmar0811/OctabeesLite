import 'package:flutter/material.dart';
import 'package:octabees/Modules/Others/common_widgets.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../Others/app_constants.dart';

class AIChat extends StatefulWidget {
  const AIChat({super.key});

  @override
  State<AIChat> createState() => _AIChatState();
}

class _AIChatState extends State<AIChat> {
  late final WebViewController _controller;
  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted) // Enable JS
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            debugPrint('Loading: $url');
          },
          onPageFinished: (url) {
            debugPrint('Finished: $url');
          },
          onWebResourceError: (error) {
            debugPrint('Error: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse('$KURL/AI'),
      headers: {
          'Authorization': 'Bearer $KToken', // 👈 Attach token here
        },); // 👈 Replace with your URL
      // ..loadRequest(Uri.parse('http://ai.octabees.com:8090')); // 👈 Replace with your URL
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LoadingModel(
      child: Scaffold(
        appBar: commonAppBar(''),
        body: WebViewWidget(controller: _controller),),
    );
  }
}
