import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const title = 'INKA SPACE';

    return MaterialApp(
      title: title,
      home: Scaffold(
        // No app bar provided to Scaffold, only a body with a
        // CustomScrollView.
        body: CustomScrollView(
          slivers: [
            // Add the app bar to the CustomScrollView.
            SliverAppBar(
              // Provide a standard title.
              title: const Text(title),
              // Pin the app bar when scrolling
              pinned: true,
              // Flexible background: use an asset image that you should
              // place in assets/images/mi_imagen.jpg
              flexibleSpace: FlexibleSpaceBar(
                background: Image.asset(
                  'assets/images/lovepik-technology-space-mobile-phone-wallpaper-background-image_400669533-330791809.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              // Make the initial height of the SliverAppBar larger than normal.
              expandedHeight: 200,
            ),
            // Next, create a SliverList
            SliverList.builder(
              // The builder function returns a ListTile with a title that
              // displays the index of the current item.
              itemBuilder: (context, index) =>
                  ListTile(title: Text('Item #$index')),
              // Builds 50 ListTiles
              itemCount: 50,
            ),
          ],
        ),
      ),
    );
  }
}
