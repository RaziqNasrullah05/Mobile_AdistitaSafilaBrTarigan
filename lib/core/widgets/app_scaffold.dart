import 'package:flutter/material.dart';
import 'package:green_shop/core/widgets/paper_texture.dart';

/// Scaffold standar Green Shop — bungkus [Scaffold] biasa dengan latar
/// kertas kraft ([PaperTexture]) supaya konsisten di semua halaman
/// tanpa menulis ulang dekorasinya di tiap file.
class AppScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final bool resizeToAvoidBottomInset;

  const AppScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      appBar: appBar,
      floatingActionButton: floatingActionButton,
      body: PaperTexture(child: body),
    );
  }
}
