import 'dart:io';
import 'package:base_module/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

 class ImagePickerController extends BaseController{
  var selectedImage = Rx<XFile?>(null);

  Future<void> pickImage(
      ImageSource source, Function(XFile? image) onImagePicked) async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source, imageQuality: 5);

    if (pickedFile != null) {
      final compressedImage = await _compressImage(File(pickedFile.path));

      if (compressedImage != null) {
        selectedImage.value =
            XFile(compressedImage.path);
        onImagePicked(XFile(compressedImage.path));
      } else {
        onImagePicked(null);
      }
    } else {
      onImagePicked(null);
    }
  }

  void clearImages() {
    selectedImage.value = null;
  }


  Future<File?> _compressImage(File imageFile) async {
    final directory = await getTemporaryDirectory();
    final targetPath =
        '${directory.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg';

    final compressedFile = await FlutterImageCompress.compressAndGetFile(
      imageFile.absolute.path,
    targetPath,
      quality: 60,
    );

    return compressedFile != null ? File(compressedFile.path) : null;
  }

  Future<void> showImageSourceDialog(
      BuildContext context, Function(XFile? image) onImagePicked) async {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Theme.of(context).cardColor,
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height:16),
            Text(
              'Select Image Source',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            SizedBox(height:20),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue[50],
                child: Icon(Icons.photo_library, color: Colors.blue),
              ),
              title: Text('Pick from Gallery'),
              onTap: () {
                Navigator.pop(context);
                pickImage(ImageSource.gallery, onImagePicked);
              },
            ),
            const Divider(),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green[50],
                child: Icon(Icons.camera_alt, color: Colors.green),
              ),
              title: Text('Take a Photo'),
              onTap: () {
                Navigator.pop(context);
                pickImage(ImageSource.camera, onImagePicked);
              },
            ),
          ],
        ),
      ),
    );
  }
}

