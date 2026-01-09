import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../controllers/place_controller.dart';
import 'add_place_view.dart';
import 'place_detail_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<PlaceController>(context);
    final date =
        DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('TourSV'),
            Text(date, style: const TextStyle(fontSize: 12)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPlaceView()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: controller.places.isEmpty
          ? const Center(child: Text('La lista está vacía'))
          : ListView.builder(
              itemCount: controller.places.length,
              itemBuilder: (context, index) {
                final place = controller.places[index];
                return ListTile(
                  title: Text(place.name),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      controller.removePlace(index);
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            PlaceDetailView(place: place),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
