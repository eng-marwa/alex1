import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Image(image: AssetImage(assetName),)
            Image.asset(
              'assets/images/pic.jpg',
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Text(
                    error.toString(),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red),
                  ),
                );
              },
              width: 100,
            ),
            // Image(image: NetworkImage(url))
            Image.network(
              'https://www.verdissimo.com/wp-content/uploads/2023/08/Verdissimo_flores_bonitas_CONT_09.jpg',
              opacity: AlwaysStoppedAnimation(0.4),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Text(
                    error.toString(),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red),
                  ),
                );
              },
            ),
            SvgPicture.network(
              'https://raw.githubusercontent.com/dnfield/flutter_svg/7d374d7107561cbd906d7c0ca26fef02cc01e7c8/example/assets/flutter_logo.svg',
              width: 100,
            ),
            SvgPicture.asset('assets/icons/image.svg', width: 100),
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.deepOrange[200],
              backgroundImage: AssetImage('assets/images/pic.jpg'),
              child: Text(
                'M',
                style: TextStyle(color: Colors.deepOrange, fontSize: 25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
