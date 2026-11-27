import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

// GANTI dengan alamat website Anda
const String alamatWeb = 'https://spp.cv-adawwaberkah.my.id/parents/login';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HalamanWeb(),
  ));
}

class HalamanWeb extends StatefulWidget {
  const HalamanWeb({super.key});

  @override
  State<HalamanWeb> createState() => _HalamanWebState();
}

class _HalamanWebState extends State<HalamanWeb> {
  late final WebViewController controller = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..loadRequest(Uri.parse(alamatWeb));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: WebViewWidget(controller: controller)),
    );
  }
}