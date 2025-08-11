import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CircularImagePicker extends StatefulWidget {
  final String? imageUrl;
  const CircularImagePicker({super.key, this.imageUrl});

  @override
  State<CircularImagePicker> createState() => _CircularImagePickerState();
}

class _CircularImagePickerState extends State<CircularImagePicker> {
  File? _imageFile;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });

      // Return image path
      Navigator.pop(context, picked.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = _imageFile != null;

    return Scaffold(
      appBar: AppBar(title: const Text("Pick Image")),
      body: Center(
        child: GestureDetector(
          onTap: _pickImage,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: hasImage ? Colors.green : Colors.grey,
                width: 3,
              ),
            ),
            child: CircleAvatar(
              radius: 60,
              backgroundImage: hasImage
                  ? FileImage(_imageFile!)
                  : widget.imageUrl != null
                      ? NetworkImage(widget.imageUrl!)
                      : const AssetImage('assets/images/bio_image.jpg')
                          as ImageProvider,
              child: hasImage ? null : const Icon(Icons.add_a_photo, size: 30),
            ),
          ),
        ),
      ),
    );
  }
}
