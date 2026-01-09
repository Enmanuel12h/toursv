import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../controllers/place_controller.dart';
import '../models/place_model.dart';

class AddPlaceView extends StatefulWidget {
  const AddPlaceView({super.key});

  @override
  State<AddPlaceView> createState() => _AddPlaceViewState();
}

class _AddPlaceViewState extends State<AddPlaceView> {
  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  File? image;
  Position? position;
  DateTime registerDate = DateTime.now();

  final picker = ImagePicker();

  void showMessage(String msg, Color color) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color,
        duration: const Duration(milliseconds: 1000),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  Future<void> _getLocation() async {
    try {
      position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {});
    } catch (_) {
      showMessage('No se pudo obtener la ubicación GPS', Colors.red);
    }
  }

  Future<void> _pickFromCamera() async {
    final XFile? picked =
        await picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  Future<void> _pickFromGallery() async {
    final XFile? picked =
        await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => image = File(picked.path));
    }
  }

  void savePlace() {
    if (nameCtrl.text.isEmpty ||
        descCtrl.text.isEmpty ||
        image == null ||
        position == null) {
      showMessage(
        'Complete todos los datos del lugar',
        Colors.red,
      );
      return;
    }

    final place = Place(
      name: nameCtrl.text,
      description: descCtrl.text,
      latitude: position!.latitude,
      longitude: position!.longitude,
      imagePath: image!.path,
      date: registerDate,
    );

    Provider.of<PlaceController>(context, listen: false)
        .addPlace(place);

    showMessage('Lugar registrado correctamente', Colors.green);

    Future.delayed(const Duration(milliseconds: 200), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate =
        DateFormat('dd/MM/yyyy HH:mm').format(registerDate);

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar lugar turístico')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: nameCtrl,
            decoration:
                const InputDecoration(labelText: 'Nombre del lugar'),
          ),
          TextField(
            controller: descCtrl,
            decoration:
                const InputDecoration(labelText: 'Descripción breve'),
          ),
          const SizedBox(height: 10),
          Text('Fecha de registro: $formattedDate'),
          const SizedBox(height: 10),
          Text(
            position == null
                ? 'Detectando ubicación...'
                : 'GPS: ${position!.latitude}, ${position!.longitude}',
          ),
          ElevatedButton(
            onPressed: _pickFromCamera,
            child: const Text('Tomar foto'),
          ),
          ElevatedButton(
            onPressed: _pickFromGallery,
            child: const Text('Seleccionar de galería'),
          ),
          if (image != null)
            Image.file(image!, height: 180),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: savePlace,
            child: const Text('Guardar lugar'),
          ),
        ],
      ),
    );
  }
}
