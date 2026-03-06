import 'package:flutter/material.dart';

class DeteilPage extends StatelessWidget {
  const DeteilPage({
    super.key,
    required this.image,
    required this.nameCoin,
    required this.price,
    required this.currency,
  });
  final String image;
  final String nameCoin;
  final double price;
  final String currency;

  final String baseUrl = "https://www.cryptocompare.com";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Hero(
                tag: nameCoin,
                child: Image.network(
                  "$image",
                  width: 120,
                  height: 120,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.image_not_supported, size: 120);
                  },
                ),
              ),

              const SizedBox(height: 30),

              Text(
                nameCoin,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 12),

              Row(
                children: [
                  Text(
                    price.toString(),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    currency,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pop(context),
      ),
    );
  }
}
