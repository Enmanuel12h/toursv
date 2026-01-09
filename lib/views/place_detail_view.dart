import 'dart:io';
import 'package:flutter/material.dart';
import '../models/place_model.dart';

class PlaceDetailView extends StatelessWidget {
  final Place place;

  const PlaceDetailView({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Image.file(File(place.imagePath)),
            const SizedBox(height: 10),
            Text(place.description),
            const SizedBox(height: 10),
            Text(
                'Ubicación: ${place.latitude}, ${place.longitude}'),
            const SizedBox(height: 10),
            Text('Fecha: ${place.date}'),
          ],
        ),
      ),
    );
  }
}
