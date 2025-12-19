import 'package:flutter/material.dart';

class IronmanScreen extends StatelessWidget {
  const IronmanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stack Layout'),
        backgroundColor: Colors.yellow,
      ),
      body: SafeArea(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 400,
              width: 400,
              child: Image.network("https://pngfre.com/wp-content/uploads/Iron-man-63.png")
            ),
            Positioned(
              height: 40,
              width: 40,
              top: 1,
              right: 1,
              child: Image.network("https://image.pngaaa.com/675/2535675-middle.png")),
            Positioned(
              bottom: 20,              
              left: 20,
              child: Container(
                height: 20,
                width: 20,
                child: Center(child: Image.network("https://images.squarespace-cdn.com/content/v1/52e9aad0e4b0b3b2a58c484a/1693999345218-68RGXKW67MRWUJ1PCRV5/Blue+Like+Button.png")),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 60,
              child: Container(
              height: 20,
              width: 20,
              color: Colors.red,
              child: Center(child: Image.network("https://w7.pngwing.com/pngs/103/961/png-transparent-black-message-art-computer-icons-menu-symbol-data-comment-template-computer-network-angle.png"),
            )),)
          ],
        ),
      ),
    );
  }
}
